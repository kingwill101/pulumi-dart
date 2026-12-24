import 'dart:convert';
import 'dart:io';

// A plugin directory can contain a binary for a different version. Retry
// only the loader's explicit same-package version mismatch, never a general
// binding failure or a request for a different provider.
final _wrongVersion = RegExp(
  r'loader returned ([\w.-]+)@([^;\s]+); requested \1@([^\s,;)]+)',
);

Future<int> generateDartSdk({
  required String schema,
  String executable = 'pulumi',
  required Directory root,
  required Directory output,
  required Map<String, String> environment,
}) async {
  Future<({int status, bool mismatch})> run(
    Map<String, String> env,
    Directory target,
  ) async {
    final process = await Process.start(
      executable,
      [
        'package',
        'gen-sdk',
        schema,
        '--language',
        'dart',
        '--out',
        target.path,
      ],
      workingDirectory: root.path,
      environment: env,
    );
    var mismatch = false;
    final errors = process.stderr
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter())
        .forEach((line) {
          stderr.writeln(line);
          final match = _wrongVersion.firstMatch(line);
          if (match != null && match[2] != match[3]) mismatch = true;
        });
    await Future.wait([stdout.addStream(process.stdout), errors]);
    return (status: await process.exitCode, mismatch: mismatch);
  }

  final first = await run(environment, output);
  if (first.status == 0 || !first.mismatch) return first.status;

  stderr.writeln(
    'Retrying SDK generation with an isolated Pulumi plugin cache.',
  );
  final home = await output.parent.createTemp('.repodoc-pulumi-');
  try {
    final backend = await Directory.fromUri(
      home.uri.resolve('state/'),
    ).create();
    // Retry into a fresh staging directory, keeping the original failure
    // isolated from the package that will be published.
    final target = Directory.fromUri(home.uri.resolve('sdk/'));
    final retry = await run({
      ...environment,
      'PULUMI_HOME': home.path,
      'PULUMI_BACKEND_URL': backend.uri.toString(),
    }, target);
    if (retry.status == 0) {
      if (await output.exists()) {
        await output.rename(home.uri.resolve('failed/').toFilePath());
      }
      await target.rename(output.path);
    }
    return retry.status;
  } finally {
    await home.delete(recursive: true);
  }
}
