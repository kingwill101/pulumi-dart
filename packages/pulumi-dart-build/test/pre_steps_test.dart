import 'dart:io';

import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  late Directory temporaryDirectory;

  setUp(() {
    temporaryDirectory = Directory.systemTemp.createTempSync(
      'dart-build-pre-steps-',
    );
  });

  tearDown(() => temporaryDirectory.deleteSync(recursive: true));

  void writePackageConfig(String directory, List<String> packages) {
    final dartTool = Directory('$directory/.dart_tool')
      ..createSync(recursive: true);
    final names = packages.map((name) => '{"name":"$name"}').join(',');
    File('${dartTool.path}/package_config.json')
        .writeAsStringSync('{"configVersion":2,"packages":[$names]}');
  }

  test('auto detects build_runner in package_config.json', () {
    writePackageConfig(temporaryDirectory.path, ['build_runner']);

    expect(
      shouldRunBuildRunner(
        DartBuildRunnerMode.auto,
        workingDirectory: temporaryDirectory.path,
      ),
      isTrue,
    );
  });

  test('auto is false when build_runner is not resolved', () {
    writePackageConfig(temporaryDirectory.path, ['example']);

    expect(
      shouldRunBuildRunner(
        DartBuildRunnerMode.auto,
        workingDirectory: temporaryDirectory.path,
      ),
      isFalse,
    );
  });

  test('always and never override package detection', () {
    expect(
      shouldRunBuildRunner(
        DartBuildRunnerMode.always,
        workingDirectory: temporaryDirectory.path,
      ),
      isTrue,
    );
    expect(
      shouldRunBuildRunner(
        DartBuildRunnerMode.never,
        workingDirectory: temporaryDirectory.path,
      ),
      isFalse,
    );
  });

  test('workspace root config does not trigger build_runner for a member', () {
    // A merged workspace package config contains build_runner from other
    // members; that must not make every member run it.
    writePackageConfig(temporaryDirectory.path, ['build_runner']);
    final member = Directory('${temporaryDirectory.path}/packages/app')
      ..createSync(recursive: true);

    expect(
      shouldRunBuildRunner(
        DartBuildRunnerMode.auto,
        workingDirectory: member.path,
      ),
      isFalse,
    );
    // ...but pub-get detection still finds the workspace config.
    expect(
      findPackageConfigPath(member.path),
      contains('.dart_tool${Platform.pathSeparator}package_config.json'),
    );
  });

  test('pubspec dependency triggers build_runner in a nested member', () {
    final member = Directory('${temporaryDirectory.path}/packages/app')
      ..createSync(recursive: true);
    File('${member.path}/pubspec.yaml').writeAsStringSync('''
name: app
dev_dependencies:
  build_runner: ^2.0.0
''');

    expect(
      shouldRunBuildRunner(
        DartBuildRunnerMode.auto,
        workingDirectory: member.path,
      ),
      isTrue,
    );
  });

  test('pub get auto runs only without a package config', () {
    expect(
      shouldRunPubGet(
        DartPubGetMode.auto,
        workingDirectory: temporaryDirectory.path,
      ),
      isTrue,
    );

    writePackageConfig(temporaryDirectory.path, ['example']);
    expect(
      shouldRunPubGet(
        DartPubGetMode.auto,
        workingDirectory: temporaryDirectory.path,
      ),
      isFalse,
    );
    expect(
      shouldRunPubGet(
        DartPubGetMode.always,
        workingDirectory: temporaryDirectory.path,
      ),
      isTrue,
    );
    expect(
      shouldRunPubGet(
        DartPubGetMode.never,
        workingDirectory: temporaryDirectory.path,
      ),
      isFalse,
    );
  });
}
