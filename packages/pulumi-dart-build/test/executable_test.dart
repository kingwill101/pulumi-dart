import 'dart:io';

import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  String touchExecutable(Directory root, List<String> parts) {
    final file = File([root.path, ...parts].join(Platform.pathSeparator))
      ..createSync(recursive: true);
    return file.path;
  }

  test('uses an explicitly configured dart executable', () {
    expect(
      resolveDartExecutable('/opt/fvm/dart', currentExecutable: '/app/program'),
      '/opt/fvm/dart',
    );
  });

  test('uses the current executable only when it is dart', () {
    expect(
      resolveDartExecutable(null, currentExecutable: '/opt/dart-sdk/bin/dart'),
      '/opt/dart-sdk/bin/dart',
    );
  });

  test('finds dart on PATH for a compiled Pulumi program', () {
    final directory = Directory.systemTemp.createTempSync('dart-build-path-');
    addTearDown(() => directory.deleteSync(recursive: true));
    final executable = touchExecutable(directory, [
      Platform.isWindows ? 'dart.exe' : 'dart',
    ]);

    expect(
      resolveDartExecutable(
        null,
        currentExecutable: '/app/pulumi-program',
        environment: {'PATH': directory.path},
      ),
      executable,
    );
  });

  test('finds dart beside a configured flutter executable', () {
    final sdk = Directory.systemTemp.createTempSync('dart-build-sdk-');
    addTearDown(() => sdk.deleteSync(recursive: true));
    final flutter = touchExecutable(sdk, [
      'bin',
      Platform.isWindows ? 'flutter.bat' : 'flutter',
    ]);
    final dart = touchExecutable(sdk, [
      'bin',
      Platform.isWindows ? 'dart.bat' : 'dart',
    ]);

    expect(
      resolveDartExecutable(
        null,
        flutterExecutable: flutter,
        currentExecutable: '/app/pulumi-program',
        environment: const {'PATH': ''},
      ),
      dart,
    );
  });

  test('fails clearly when no Dart SDK executable can be found', () {
    expect(
      () => resolveDartExecutable(
        null,
        currentExecutable: '/app/pulumi-program',
        environment: const {'PATH': ''},
      ),
      throwsA(isA<StateError>()),
    );
  });

  test('finds flutter beside a dart executable in a Flutter SDK', () {
    final sdk = Directory.systemTemp.createTempSync('dart-build-flutter-');
    addTearDown(() => sdk.deleteSync(recursive: true));
    final name = Platform.isWindows ? 'flutter.bat' : 'flutter';
    final flutter = touchExecutable(sdk, ['bin', name]);
    final dart = touchExecutable(sdk, [
      'bin',
      'cache',
      'dart-sdk',
      'bin',
      Platform.isWindows ? 'dart.bat' : 'dart',
    ]);

    expect(
      resolveFlutterExecutable(
        null,
        dartExecutable: dart,
        currentExecutable: '/app/pulumi-program',
        environment: const {'PATH': ''},
      ),
      flutter,
    );
  });

  test('finds an FVM flutter SDK from the working directory', () {
    final project = Directory.systemTemp.createTempSync('dart-build-fvm-');
    addTearDown(() => project.deleteSync(recursive: true));
    final name = Platform.isWindows ? 'flutter.bat' : 'flutter';
    final flutter = touchExecutable(project, [
      '.fvm',
      'flutter_sdk',
      'bin',
      name,
    ]);

    expect(
      resolveFlutterExecutable(
        null,
        dartExecutable: '/nonexistent/dart-sdk/bin/dart',
        currentExecutable: '/app/pulumi-program',
        environment: const {'PATH': ''},
        workingDirectory: project.path,
      ),
      flutter,
    );
  });

  test('finds flutter on PATH', () {
    final directory = Directory.systemTemp.createTempSync('flutter-path-');
    addTearDown(() => directory.deleteSync(recursive: true));
    final flutter = touchExecutable(directory, [
      Platform.isWindows ? 'flutter.bat' : 'flutter',
    ]);

    expect(
      resolveFlutterExecutable(
        null,
        dartExecutable: '/nonexistent/dart-sdk/bin/dart',
        currentExecutable: '/app/pulumi-program',
        environment: {'PATH': directory.path},
      ),
      flutter,
    );
  });

  test('fails clearly when no Flutter SDK executable can be found', () {
    expect(
      () => resolveFlutterExecutable(
        null,
        dartExecutable: '/nonexistent/dart-sdk/bin/dart',
        currentExecutable: '/app/pulumi-program',
        environment: const {'PATH': ''},
      ),
      throwsA(isA<StateError>()),
    );
  });
}
