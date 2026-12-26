import 'dart:io';

import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

/// Executes rendered scripts against tiny fixture packages so quoting and
/// CLI flag drift fail loudly instead of at deploy time.
void main() {
  final flutterSmoke =
      Platform.environment['PULUMI_DART_BUILD_FLUTTER_SMOKE'] == '1';

  Future<Directory> fixture() async {
    final root = Directory.systemTemp.createTempSync('dart-build-smoke-');
    addTearDown(() => root.deleteSync(recursive: true));
    File('${root.path}/pubspec.yaml').writeAsStringSync(
      'name: smoke\nenvironment:\n  sdk: ">=3.13.0 <4.0.0"\n',
    );
    File('${root.path}/bin/main.dart')
      ..createSync(recursive: true)
      ..writeAsStringSync("void main() { print('smoke'); }\n");
    File('${root.path}/web/main.dart')
      ..createSync(recursive: true)
      ..writeAsStringSync("void main() { print('smoke'); }\n");
    return root;
  }

  Future<ProcessResult> runScript(
    Directory root,
    DartBuildTarget target, {
    String? flutterExecutable,
  }) {
    final script = renderDartBuildScript(
      target: target,
      dartExecutable: resolveDartExecutable(null),
      flutterExecutable: flutterExecutable,
      runPubGet: true,
    );
    return Process.run('/bin/sh', ['-c', script], workingDirectory: root.path);
  }

  test('dart compile kernel script builds and archives', () async {
    final root = await fixture();
    final result = await runScript(
      root,
      DartBuildTarget.kernel(
        entryPoint: 'bin/main.dart',
        outputPath: 'build_deploy/bin/app.dill',
      ),
    );
    expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
    expect(File('${root.path}/build_deploy/bin/app.dill').existsSync(), isTrue);
    expect(File('${root.path}/build_deploy.tar.gz').existsSync(), isTrue);
  });

  test('dart compile js script builds and archives sidecars', () async {
    final root = await fixture();
    final result = await runScript(
      root,
      DartBuildTarget.javascript(
        entryPoint: 'web/main.dart',
        outputPath: 'build_deploy/web/main.js',
      ),
    );
    expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
    expect(File('${root.path}/build_deploy/web/main.js').existsSync(), isTrue);
    expect(
      File('${root.path}/build_deploy/web/main.js.map').existsSync(),
      isTrue,
    );
    expect(File('${root.path}/build_deploy.tar.gz').existsSync(), isTrue);
  });

  test(
    'flutter build web script builds a minimal app',
    () async {
      final root = Directory.systemTemp.createTempSync('dart-build-flutter-');
      addTearDown(() => root.deleteSync(recursive: true));
      File('${root.path}/pubspec.yaml').writeAsStringSync('''
name: smoke
description: smoke
publish_to: none
version: 1.0.0
environment:
  sdk: ">=3.13.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
flutter:
  uses-material-design: true
''');
      File('${root.path}/lib/main.dart')
        ..createSync(recursive: true)
        ..writeAsStringSync('''
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Scaffold(body: Text('hi'))));
''');
      File('${root.path}/web/index.html')
        ..createSync(recursive: true)
        ..writeAsStringSync('''
<!DOCTYPE html><html><head><base href="\$FLUTTER_BASE_HREF">
<title>smoke</title></head><body>
<script src="flutter_bootstrap.js" async></script></body></html>
''');
      final flutter = resolveFlutterExecutable(null);
      final result = await runScript(
        root,
        DartBuildTarget.flutterWeb(),
        flutterExecutable: flutter,
      );
      expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
      expect(File('${root.path}/build/web/index.html').existsSync(), isTrue);
      expect(File('${root.path}/build/web.tar.gz').existsSync(), isTrue);
    },
    skip: flutterSmoke
        ? false
        : 'set PULUMI_DART_BUILD_FLUTTER_SMOKE=1 to run the Flutter smoke test',
  );
}
