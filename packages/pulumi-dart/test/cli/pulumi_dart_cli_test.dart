import 'dart:io';

import 'package:pulumi/src/cli/install_language_host_cli.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  Future<int> runCli(
    List<String> args, {
    StringSink? out,
    StringSink? err,
  }) async {
    final runner = createPulumiDartRunner(out: out, err: err);
    return await runner.run(args) ?? 0;
  }

  Future<int> runInstall(
    List<String> args, {
    Map<String, String>? environment,
    StringSink? out,
    StringSink? err,
    Future<Directory> Function(String prefix)? createTempDir,
    Future<void> Function(String url, File file)? downloadFile,
    Future<void> Function(String path)? makeExecutable,
    Future<int> Function(String scriptPath, List<String> args)? runInstaller,
  }) {
    final installer = LanguageHostInstaller(
      environment: environment,
      createTempDir: createTempDir,
      downloadFile: downloadFile,
      makeExecutable: makeExecutable,
      runInstaller: runInstaller,
      log: (line) => (out ?? stdout).writeln(line),
    );
    final runner = createPulumiDartRunner(
      installer: installer,
      out: out,
      err: err,
    );
    return runner
        .run(['install-language-host', ...args])
        .then((code) => code ?? 0);
  }

  group('runner', () {
    test('prints usage with no args', () async {
      final out = StringBuffer();
      final err = StringBuffer();

      final exitCode = await runCli([], out: out, err: err);

      expect(exitCode, 0);
      expect(out.toString(), contains('Pulumi Dart utility CLI'));
      expect(err.toString(), isEmpty);
    });

    test('prints usage with help flag', () async {
      final out = StringBuffer();

      final exitCode = await runCli(['--help'], out: out);

      expect(exitCode, 0);
      expect(out.toString(), contains('Usage:'));
    });

    test('returns error for unknown command', () async {
      final out = StringBuffer();
      final err = StringBuffer();

      final exitCode = await runCli(['unknown'], out: out, err: err);

      expect(exitCode, 2);
      expect(err.toString(), contains('Unknown command: unknown'));
      expect(out.toString(), contains('Usage:'));
    });
  });

  group('install-language-host command', () {
    test('uses defaults when no flags are provided', () async {
      final out = StringBuffer();
      late String capturedUrl;
      late String capturedScriptPath;
      late List<String> capturedArgs;

      final exitCode = await runInstall(
        const [],
        out: out,
        createTempDir: Directory.systemTemp.createTemp,
        downloadFile: (url, file) async {
          capturedUrl = url;
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (scriptPath, args) async {
          capturedScriptPath = scriptPath;
          capturedArgs = args;
          return 0;
        },
      );

      expect(exitCode, 0);
      final pubspec =
          loadYaml(await File('pubspec.yaml').readAsString()) as YamlMap;
      final tag = 'pulumi-v${pubspec['version']}';
      expect(
        capturedUrl,
        'https://raw.githubusercontent.com/kingwill101/pulumi-dart/$tag/scripts/install-pulumi-language-dart.sh',
      );
      expect(capturedScriptPath, contains('install-pulumi-language-dart.sh'));
      expect(
        capturedArgs,
        buildInstallerScriptArgs(repo: defaultPulumiDartRepo),
      );
      expect(out.toString(), contains('Running installer script from:'));
    });

    test('applies installer ref environment override', () async {
      late String capturedUrl;

      final exitCode = await runInstall(
        const [],
        environment: const {'PULUMI_DART_INSTALLER_REF': 'next'},
        createTempDir: Directory.systemTemp.createTemp,
        downloadFile: (url, file) async {
          capturedUrl = url;
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (_, _) async => 0,
      );

      expect(exitCode, 0);
      expect(
        capturedUrl,
        'https://raw.githubusercontent.com/kingwill101/pulumi-dart/next/scripts/install-pulumi-language-dart.sh',
      );
    });

    test('applies repo env override and forwards flags', () async {
      late String capturedUrl;
      late List<String> capturedArgs;

      final exitCode = await runInstall(
        const [
          '--ref',
          'stable',
          '--version',
          'v3.0.0',
          '--install-dir',
          '/tmp/bin',
        ],
        environment: {'PULUMI_DART_RELEASE_REPO': 'example/pulumi-dart'},
        createTempDir: Directory.systemTemp.createTemp,
        downloadFile: (url, file) async {
          capturedUrl = url;
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (_, args) async {
          capturedArgs = args;
          return 0;
        },
      );

      expect(exitCode, 0);
      expect(
        capturedUrl,
        'https://raw.githubusercontent.com/example/pulumi-dart/stable/scripts/install-pulumi-language-dart.sh',
      );
      expect(capturedArgs, [
        '--version',
        'v3.0.0',
        '--install-dir',
        '/tmp/bin',
        '--repo',
        'example/pulumi-dart',
      ]);
    });

    test('flag repo overrides env repo', () async {
      late String capturedUrl;

      final exitCode = await runInstall(
        const ['--repo', 'flag/repo'],
        environment: {'PULUMI_DART_RELEASE_REPO': 'env/repo'},
        createTempDir: Directory.systemTemp.createTemp,
        downloadFile: (url, file) async {
          capturedUrl = url;
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (_, _) async => 0,
      );

      expect(exitCode, 0);
      expect(
        capturedUrl,
        buildInstallerScriptUrl(repo: 'flag/repo', ref: defaultPulumiDartRef),
      );
    });

    test('parses --flag=value forms via the command parser', () async {
      late List<String> capturedArgs;

      final exitCode = await runInstall(
        const ['--version=v3.0.0'],
        createTempDir: Directory.systemTemp.createTemp,
        downloadFile: (_, file) async {
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (_, args) async {
          capturedArgs = args;
          return 0;
        },
      );

      expect(exitCode, 0);
      expect(capturedArgs, containsAll(['--version', 'v3.0.0']));
    });

    test('propagates installer exit code', () async {
      final exitCode = await runInstall(
        const [],
        createTempDir: Directory.systemTemp.createTemp,
        downloadFile: (_, file) async {
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (_, _) async => 17,
      );

      expect(exitCode, 17);
    });

    test('cleans up temp directory after running', () async {
      late Directory createdDir;

      final exitCode = await runInstall(
        const [],
        createTempDir: (prefix) async {
          createdDir = await Directory.systemTemp.createTemp(prefix);
          return createdDir;
        },
        downloadFile: (_, file) async {
          await file.writeAsString('#!/usr/bin/env bash\n');
        },
        makeExecutable: (_) async {},
        runInstaller: (_, _) async => 0,
      );

      expect(exitCode, 0);
      expect(await createdDir.exists(), isFalse);
    });
  });
}
