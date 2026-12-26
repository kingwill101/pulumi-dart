import 'dart:io';

import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('dart-build-digest-');
    File('${root.path}/pubspec.yaml').writeAsStringSync('name: example');
    File('${root.path}/lib/main.dart')
      ..createSync(recursive: true)
      ..writeAsStringSync('void main() {}');
  });

  tearDown(() => root.deleteSync(recursive: true));

  test('changes for Dart sources and manifests but ignores build output', () {
    final initial = dartBuildSourceDigest(root.path);
    File('${root.path}/lib/main.dart').writeAsStringSync('void main() => 1;');
    final sourceChanged = dartBuildSourceDigest(root.path);
    expect(sourceChanged, isNot(initial));

    File('${root.path}/build/output.js')
      ..createSync(recursive: true)
      ..writeAsStringSync('ignored');
    expect(dartBuildSourceDigest(root.path), sourceChanged);

    File('${root.path}/pubspec.lock').writeAsStringSync('packages: {}');
    expect(dartBuildSourceDigest(root.path), isNot(sourceChanged));
  });

  test('changes for non-Dart inputs such as web and assets', () {
    final initial = dartBuildSourceDigest(root.path);

    File('${root.path}/web/index.html')
      ..createSync(recursive: true)
      ..writeAsStringSync('<html></html>');
    final webChanged = dartBuildSourceDigest(root.path);
    expect(webChanged, isNot(initial));

    File('${root.path}/assets/logo.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync('logo');
    expect(dartBuildSourceDigest(root.path), isNot(webChanged));
  });

  test('ignored paths never feed back into the digest', () {
    File('${root.path}/build_deploy/bin/server')
      ..createSync(recursive: true)
      ..writeAsStringSync('binary');
    File('${root.path}/build_deploy.tar.gz').writeAsStringSync('archive');

    final withIgnored = dartBuildSourceDigest(
      root.path,
      ignoredPaths: ['build_deploy/bin/server', 'build_deploy.tar.gz'],
    );
    File('${root.path}/build_deploy.tar.gz').writeAsStringSync('changed');
    expect(
      dartBuildSourceDigest(
        root.path,
        ignoredPaths: ['build_deploy/bin/server', 'build_deploy.tar.gz'],
      ),
      withIgnored,
    );
  });

  test('missing directory hashes to a stable placeholder', () {
    final missing = '${root.path}/does-not-exist';
    expect(dartBuildSourceDigest(missing), dartBuildSourceDigest(missing));
    expect(
      dartBuildSourceDigest(missing),
      isNot(dartBuildSourceDigest(root.path)),
    );
  });
}
