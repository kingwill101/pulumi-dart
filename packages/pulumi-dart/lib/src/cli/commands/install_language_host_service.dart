import 'dart:convert';
import 'dart:io';

const defaultPulumiDartRepo = 'kingwill101/pulumi-dart';
// Keep this aligned with the package release tag so installed CLIs bootstrap
// from immutable source rather than a moving repository branch.
const defaultPulumiDartRef = 'pulumi-v3.2.0';

/// Runs [action] under a labelled progress task, when the caller provides one.
typedef TaskRunner = Future<void> Function(
  String label,
  Future<void> Function() action,
);

/// Installs `pulumi-language-dart` via the repository installer script.
final class LanguageHostInstaller {
  LanguageHostInstaller({
    this._environment,
    this._createTempDir,
    this._downloadFile,
    this._makeExecutable,
    this._runInstaller,
    this._runTask,
    void Function(String line)? log,
  }) : _log = log ?? stdout.writeln;

  final Map<String, String>? _environment;
  final Future<Directory> Function(String prefix)? _createTempDir;
  final Future<void> Function(String url, File file)? _downloadFile;
  final Future<void> Function(String path)? _makeExecutable;
  final Future<int> Function(String scriptPath, List<String> args)?
  _runInstaller;
  final void Function(String line) _log;
  final TaskRunner? _runTask;

  /// Downloads the installer for the resolved repository/ref and runs it,
  /// forwarding [version] and [installDir] when set.
  Future<int> install({
    String? version,
    String? installDir,
    String? repo,
    String? ref,
  }) async {
    final env = _environment ?? Platform.environment;

    final resolvedRepo =
        repo ?? env['PULUMI_DART_RELEASE_REPO'] ?? defaultPulumiDartRepo;
    final resolvedRef =
        ref ?? env['PULUMI_DART_INSTALLER_REF'] ?? defaultPulumiDartRef;

    final scriptUrl = buildInstallerScriptUrl(
      repo: resolvedRepo,
      ref: resolvedRef,
    );
    final createDir =
        _createTempDir ?? ((prefix) => Directory.systemTemp.createTemp(prefix));
    final fetchScript = _downloadFile ?? _downloadFileImpl;
    final markExecutable = _makeExecutable ?? _makeExecutableImpl;
    final invokeInstaller = _runInstaller ?? _runInstallerImpl;

    final tempDir = await createDir('pulumi-dart-install-');
    final scriptFile = File('${tempDir.path}/install-pulumi-language-dart.sh');

    try {
      await _step('Download installer script', () async {
        await fetchScript(scriptUrl, scriptFile);
        await markExecutable(scriptFile.path);
      });

      final scriptArgs = buildInstallerScriptArgs(
        repo: resolvedRepo,
        version: version,
        installDir: installDir,
      );

      _log('Running installer script from: $scriptUrl');
      return await invokeInstaller(scriptFile.path, scriptArgs);
    } finally {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    }
  }

  Future<void> _step(String label, Future<void> Function() action) async {
    final runTask = _runTask;
    if (runTask == null) {
      await action();
      return;
    }
    await runTask(label, action);
  }

  static Future<void> _makeExecutableImpl(String path) async {
    final result = await Process.run('chmod', ['0755', path]);
    if (result.exitCode != 0) {
      throw ProcessException(
        'chmod',
        ['0755', path],
        '${result.stderr}',
        result.exitCode,
      );
    }
  }

  static Future<int> _runInstallerImpl(
    String scriptPath,
    List<String> args,
  ) async {
    final process = await Process.start('bash', [scriptPath, ...args]);
    await stdout.addStream(process.stdout);
    await stderr.addStream(process.stderr);
    return process.exitCode;
  }

  static Future<void> _downloadFileImpl(String url, File file) async {
    final client = HttpClient();
    try {
      final request = await client.getUrl(Uri.parse(url));
      request.headers.set(HttpHeaders.userAgentHeader, 'pulumi-dart-installer');
      final response = await request.close();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        final body = await utf8.decoder.bind(response).join();
        throw ProcessException(
          'download',
          [url],
          'Failed to download installer script (HTTP ${response.statusCode}): $body',
        );
      }
      await response.pipe(file.openWrite());
    } finally {
      client.close(force: true);
    }
  }
}

/// Builds the raw GitHub URL for the installer shell script.
String buildInstallerScriptUrl({required String repo, required String ref}) {
  return 'https://raw.githubusercontent.com/$repo/$ref/scripts/install-pulumi-language-dart.sh';
}

/// Builds the installer shell arguments forwarded to the script.
List<String> buildInstallerScriptArgs({
  required String repo,
  String? version,
  String? installDir,
}) {
  final scriptArgs = <String>[];
  if (version != null && version.isNotEmpty) {
    scriptArgs.addAll(['--version', version]);
  }
  if (installDir != null && installDir.isNotEmpty) {
    scriptArgs.addAll(['--install-dir', installDir]);
  }
  scriptArgs.addAll(['--repo', repo]);
  return scriptArgs;
}
