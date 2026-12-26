import 'dart:io';

import 'package:path/path.dart' as p;

import '../../infrastructure/dart_cli.dart';

final class AuthoredExampleGenerator {
  const AuthoredExampleGenerator();

  Future<void> generate({
    required Directory repositoryRoot,
    required String provider,
    required String sourcePath,
    required Directory generatedPackage,
    required Map<String, String> environment,
  }) async {
    final source = Directory(
      p.normalize(p.join(repositoryRoot.path, sourcePath)),
    );
    if (!p.isWithin(repositoryRoot.path, source.path)) {
      throw ArgumentError.value(
        sourcePath,
        'sourcePath',
        'Authored example source must remain inside the repository.',
      );
    }
    final projectFile = File(p.join(source.path, 'Pulumi.yaml'));
    final dartSource = File(p.join(source.path, 'main.dart'));
    if (!projectFile.existsSync() && !dartSource.existsSync()) {
      throw FileSystemException(
        'Authored example source is missing Pulumi.yaml or main.dart',
        source.path,
      );
    }

    final destination = File(
      p.join(generatedPackage.path, 'example', 'main.dart'),
    );
    destination.parent.createSync(recursive: true);

    final List<File> generatedFiles;
    final String entrypoint;
    if (dartSource.existsSync()) {
      dartSource.copySync(destination.path);
      generatedFiles = [destination];
      entrypoint = 'example/main.dart';
    } else {
      generatedFiles = await _convertYaml(
        provider: provider,
        source: source,
        generatedPackage: generatedPackage,
        repositoryRoot: repositoryRoot,
        environment: environment,
      );
      entrypoint = 'example/bin/main.dart';
    }

    for (final file in generatedFiles) {
      _nameStack(file, provider);
    }
    _writeProjectManifest(generatedPackage, provider, entrypoint);

    _copyAssets(source, generatedPackage);

    final format = await DartCli.resolve(environment: environment)
        .run(['format', for (final file in generatedFiles) file.path]);
    if (format.exitCode != 0) {
      throw ProcessException(
        'dart',
        ['format', destination.path],
        '${format.stdout}${format.stderr}',
        format.exitCode,
      );
    }
    syncReadmeExample(generatedPackage, provider);
  }

  /// Replace only the example owned by the SDK generator.
  void syncReadmeExample(Directory package, String provider) {
    final readme = File(p.join(package.path, 'README.md'));
    if (!readme.existsSync()) return;
    final text = readme.readAsStringSync();
    const start = '<!-- example:start -->';
    const end = '<!-- example:end -->';
    final marker = text.indexOf(start);
    if (marker < 0) return;
    final from = marker + start.length;
    final to = text.indexOf(end, from);
    if (to < 0) throw FormatException('Missing $end in ${readme.path}');
    final stackFile = File(
      p.join(package.path, 'example', 'lib', 'stack.dart'),
    );
    final program =
        (stackFile.existsSync()
                ? stackFile
                : File(p.join(package.path, 'example', 'main.dart')))
            .readAsStringSync()
            .trim();
    final note = switch (provider) {
      'appwrite' => 'Set the endpoint, apiKey, and organizationId stack configuration keys before previewing.',
      'google-native' => 'Set the project and bucketName stack configuration keys before previewing.',
      'terraform' => 'Copy example/terraform.tfstate to the project root. The sample state exports a message.',
      'docker' => 'Start Docker and copy example/Dockerfile to the project root. The image stays local.',
      'docker-build' =>
        'Start Docker with BuildKit enabled before building the image.',
      'kubernetes' => 'Check your current kubeconfig context. This stack creates a namespace in that cluster.',
      'pulumiservice' => 'This creates a Pulumi Cloud access token. Keep the token output secret.',
      'aws-apigateway' => 'Also add [pulumi_aws](https://pub.dev/packages/pulumi_aws) for the AWS resource imports.',
      'random' ||
      'tls' ||
      'command' => 'You can run this stack without cloud credentials.',
      'aws' || 'gcp' => 'This example enables forceDestroy. Use a new test bucket only because destroying it can delete its contents.',
      _ => '',
    };
    final intro = note.isEmpty ? '' : '$note\n\n';
    readme.writeAsStringSync(
      text.replaceRange(from, to, '\n$intro~~~dart\n$program\n~~~\n'),
    );
  }

  void _writeProjectManifest(
    Directory generatedPackage,
    String provider,
    String entrypoint,
  ) {
    File(p.join(generatedPackage.path, 'Pulumi.yaml')).writeAsStringSync(
      'name: dart-${provider.replaceAll('_', '-')}-example\n'
      'runtime: dart\n'
      'main: $entrypoint\n',
    );
  }

  void _nameStack(File program, String provider) {
    final stackName =
        '${provider.split(RegExp(r'[-_]')).where((part) => part.isNotEmpty).map((part) => '${part[0].toUpperCase()}${part.substring(1)}').join()}Stack';
    final source = program.readAsStringSync();
    program.writeAsStringSync(
      source
          .replaceAll('GeneratedStack', stackName)
          .replaceAll('ExampleStack', stackName),
    );
  }

  /// Converts the authored YAML example with `pulumi convert` and copies
  /// the generated split layout (`lib/stack.dart` + `bin/main.dart`) into
  /// the package's `example/` directory. Returns the copied files.
  Future<List<File>> _convertYaml({
    required String provider,
    required Directory source,
    required Directory generatedPackage,
    required Directory repositoryRoot,
    required Map<String, String> environment,
  }) async {
    final output = Directory(
      p.join(repositoryRoot.path, '.gen', 'example-gen', provider),
    );
    if (output.existsSync()) {
      output.deleteSync(recursive: true);
    }
    output.createSync(recursive: true);

    final arguments = [
      'convert',
      '--from',
      'yaml',
      '--language',
      'dart',
      '--out',
      output.path,
      '--generate-only',
      '--strict',
    ];
    final conversion = await Process.start(
      'pulumi',
      arguments,
      workingDirectory: source.path,
      environment: environment,
      runInShell: false,
    );
    await stdout.addStream(conversion.stdout);
    await stderr.addStream(conversion.stderr);
    final conversionStatus = await conversion.exitCode;
    if (conversionStatus != 0) {
      throw ProcessException(
        'pulumi',
        arguments,
        'Could not convert the authored $provider example.',
        conversionStatus,
      );
    }

    final stackSource = File(p.join(output.path, 'lib', 'stack.dart'));
    final entrypointSource = File(p.join(output.path, 'bin', 'main.dart'));
    if (!stackSource.existsSync() || !entrypointSource.existsSync()) {
      throw StateError(
        'Expected generated Dart program lib/stack.dart and bin/main.dart '
        'for $provider in ${output.path}.',
      );
    }

    final stackDestination = File(
      p.join(generatedPackage.path, 'example', 'lib', 'stack.dart'),
    );
    final entrypointDestination = File(
      p.join(generatedPackage.path, 'example', 'bin', 'main.dart'),
    );
    stackDestination.parent.createSync(recursive: true);
    entrypointDestination.parent.createSync(recursive: true);
    stackSource.copySync(stackDestination.path);
    entrypointSource.copySync(entrypointDestination.path);
    // SDK packages analyze example/ with recommended lints, which flag the
    // shim's relative import of lib/stack.dart; conformance projects have
    // no analysis_options and don't need this.
    final entrypointText = entrypointDestination.readAsStringSync();
    const ignoreComment = '// ignore_for_file: avoid_relative_lib_imports\n';
    if (!entrypointText.startsWith(ignoreComment)) {
      entrypointDestination.writeAsStringSync('$ignoreComment$entrypointText');
    }

    // Drop the pre-split single-file example if one is still around.
    final staleMain = File(
      p.join(generatedPackage.path, 'example', 'main.dart'),
    );
    if (staleMain.existsSync()) staleMain.deleteSync();

    return [stackDestination, entrypointDestination];
  }

  void _copyAssets(Directory source, Directory generatedPackage) {
    for (final asset in source.listSync(recursive: true).whereType<File>()) {
      final relativePath = p.relative(asset.path, from: source.path);
      if (relativePath == 'Pulumi.yaml' ||
          relativePath == 'Main.yaml' ||
          relativePath == 'main.dart') {
        continue;
      }
      final assetDestination = File(
        p.join(generatedPackage.path, 'example', relativePath),
      );
      assetDestination.parent.createSync(recursive: true);
      asset.copySync(assetDestination.path);
    }
  }
}
