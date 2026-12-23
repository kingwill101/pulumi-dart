import 'dart:io';

import 'package:repodoc/src/commands/packages/pubspec_dependencies.dart';
import 'package:test/test.dart';

void main() {
  late Directory temporaryDirectory;
  late File pubspec;

  setUp(() {
    temporaryDirectory = Directory.systemTemp.createTempSync(
      'repodoc-pubspec-dependencies-',
    );
    pubspec = File('${temporaryDirectory.path}/pubspec.yaml');
  });

  tearDown(() => temporaryDirectory.deleteSync(recursive: true));

  test('reads only Pulumi provider dependency constraints', () {
    pubspec.writeAsStringSync('''
name: example
dependencies:
    pulumi: 3.0.0
    pulumi_aws: ^7.43.0
    pulumi_docker: ^5.1.0 # workspace provider
dev_dependencies:
    pulumi_test: ^1.0.0
''');

    expect(readPulumiProviderDependencyConstraints(pubspec), {
      'pulumi_aws': '^7.43.0',
      'pulumi_docker': '^5.1.0',
    });
  });

  test('preserves existing constraints in a regenerated pubspec', () {
    pubspec.writeAsStringSync('''
name: example
dependencies:
    pulumi: 3.0.0
    pulumi_aws: ^7.38.0
    pulumi_docker: ^4.6.0
''');

    preservePulumiProviderDependencyConstraints(pubspec, {
      'pulumi_docker': '^5.1.0',
    });

    expect(pubspec.readAsStringSync(), '''
name: example
dependencies:
    pulumi: 3.0.0
    pulumi_aws: ^7.38.0
    pulumi_docker: ^5.1.0
''');
  });

  test('rewrites exact pins and incompatible provider constraints only', () {
    String rewrite(String line) => rewritePulumiProviderDependencyLine(
      line,
      packageName: 'pulumi_gcp',
      localPackageVersion: '9.36.1+1',
      targetPackageVersion: '10.6.0+1',
      upstreamVersion: '10.6.0',
    );

    expect(rewrite('  pulumi_gcp: 9.36.1+1'), '  pulumi_gcp: 10.6.0+1');
    expect(rewrite('  pulumi_gcp: "9.36.1+1"'), '  pulumi_gcp: "10.6.0+1"');
    expect(rewrite('  pulumi_gcp: ^9.35.0'), '  pulumi_gcp: ^10.6.0');
    expect(
      rewrite('  pulumi_gcp: ^9.35.0 # workspace provider'),
      '  pulumi_gcp: ^10.6.0 # workspace provider',
    );
    expect(rewrite('  pulumi_aws: ^9.35.0'), '  pulumi_aws: ^9.35.0');

    final compatible = rewritePulumiProviderDependencyLine(
      '  pulumi_gcp: ^10.0.0',
      packageName: 'pulumi_gcp',
      localPackageVersion: '9.36.1+1',
      targetPackageVersion: '10.6.0+1',
      upstreamVersion: '10.6.0',
    );
    expect(compatible, '  pulumi_gcp: ^10.0.0');
  });

  test('detects pubspecs whose provider constraint must be raised', () {
    pubspec.writeAsStringSync('''
name: example
dependencies:
  pulumi_gcp: ^9.35.0
''');
    expect(
      pubspecDependsOnProviderUpdate(
        pubspec,
        packageName: 'pulumi_gcp',
        localPackageVersion: '9.36.1+1',
        targetPackageVersion: '10.6.0+1',
        upstreamVersion: '10.6.0',
      ),
      isTrue,
    );

    pubspec.writeAsStringSync('''
name: example
dependencies:
  pulumi_gcp: ^10.0.0
''');
    expect(
      pubspecDependsOnProviderUpdate(
        pubspec,
        packageName: 'pulumi_gcp',
        localPackageVersion: '9.36.1+1',
        targetPackageVersion: '10.6.0+1',
        upstreamVersion: '10.6.0',
      ),
      isFalse,
    );
  });
}
