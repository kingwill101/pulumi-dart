import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  test('copyWith overrides archive and preserves other fields', () {
    final args = DartBuildArgs(
      workingDirectory: './backend',
      target: DartBuildTarget.executable(entryPoint: 'bin/server.dart'),
      pubGet: DartPubGetMode.always,
      archive: false,
      archivePath: 'build/server.tar.gz',
      additionalArguments: ['--extra'],
    );

    final copied = args.copyWith(archive: true);

    expect(copied.archive, isTrue);
    expect(copied.workingDirectory, './backend');
    expect(copied.pubGet, DartPubGetMode.always);
    expect(copied.archivePath, 'build/server.tar.gz');
    expect(copied.additionalArguments, ['--extra']);
    expect(copied.target, same(args.target));
    // Original is unchanged.
    expect(args.archive, isFalse);
  });

  test('copyWith defaults keep every field', () {
    final args = DartBuildArgs(
      target: DartBuildTarget.flutterWeb(baseHref: '/app/'),
    );
    final copied = args.copyWith();
    expect(copied.target, same(args.target));
    expect(copied.archive, args.archive);
    expect(copied.workingDirectory, args.workingDirectory);
    expect(copied.resolvedArchivePath, 'build/web.tar.gz');
  });
}
