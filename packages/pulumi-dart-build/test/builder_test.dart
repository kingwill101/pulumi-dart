import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  test('fluent chain assembles args with target shortcuts', () {
    final args = DartBuildBuilder('server')
        .executable(
          entryPoint: 'bin/server.dart',
          targetArch: DartBuildArch.arm64,
        )
        .workingDirectory('./backend')
        .pubGet(DartPubGetMode.always)
        .buildRunner(DartBuildRunnerMode.always, arguments: ['--release'])
        .buildRunnerArgument('--verbose')
        .additionalArgument('--extra')
        .preCommand('echo before')
        .postCommand('echo after')
        .archivePath('build/server.tar.gz')
        .cleanOnDelete(true)
        .buildArgs();

    expect(args.workingDirectory, './backend');
    expect(args.pubGet, DartPubGetMode.always);
    expect(args.buildRunnerArguments, ['--release', '--verbose']);
    expect(args.additionalArguments, ['--extra']);
    expect(args.preCommands, ['echo before']);
    expect(args.postCommands, ['echo after']);
    expect(args.resolvedArchivePath, 'build/server.tar.gz');
    expect(args.cleanOnDelete, isTrue);

    final target = args.target as DartExecutableBuildTarget;
    expect(target.entryPoint, 'bin/server.dart');
    expect(target.targetArch, DartBuildArch.arm64);
    expect(target.targetOs, DartBuildOs.linux);
  });

  test('builder defines merge over target defines regardless of order', () {
    final args = DartBuildBuilder('server')
        .executable(
          entryPoint: 'bin/server.dart',
          defines: {'A': 'target', 'B': 'target'},
        )
        .define('B', 'builder')
        .define('C', pulumi.Output.create('output'))
        .buildArgs();

    expect(args.target.defines.keys, containsAll(['A', 'B', 'C']));
  });

  test('flutter web builder carries web defines', () {
    final args = DartBuildBuilder('web')
        .flutterWeb(mode: FlutterBuildMode.profile, wasm: true)
        .define('APP_ID', 'abc')
        .webDefine('WEB_ONLY', 'yes')
        .buildArgs();

    final target = args.target as FlutterWebBuildTarget;
    expect(target.mode, FlutterBuildMode.profile);
    expect(target.wasm, isTrue);
    expect(target.dartDefines.keys, contains('APP_ID'));
    expect(target.webDefines.keys, contains('WEB_ONLY'));
  });

  test('defines on a cli target fail clearly', () {
    final builder = DartBuildBuilder('cli').cli().define('X', 'y');
    expect(builder.buildArgs, throwsArgumentError);
  });

  test('web defines on a dart target fail clearly', () {
    final builder = DartBuildBuilder('server')
        .executable(entryPoint: 'bin/server.dart')
        .webDefine('X', 'y');
    expect(builder.buildArgs, throwsArgumentError);
  });

  test('missing target fails before any resource is created', () {
    expect(DartBuildBuilder('x').buildArgs, throwsStateError);
    expect(DartBuildBuilder('x').build, throwsStateError);
  });

  test('target() accepts a prebuilt target and defaults apply', () {
    final args = DartBuildBuilder('site')
        .target(DartBuildTarget.javascript(entryPoint: 'web/main.dart'))
        .disableDigest()
        .archive(false)
        .buildArgs();

    expect(args.digest, DartDigestMode.off);
    expect(args.archive, isFalse);
    expect(args.resolvedArchivePath, isNull);
    expect(args.workingDirectory, '.');
  });

  test('withDartDefines preserves target fields', () {
    final original = DartBuildTarget.jitSnapshot(
      entryPoint: 'bin/main.dart',
      outputPath: 'out/app.jit',
      trainingArguments: ['--warm'],
      verbosity: DartVerbosity.error,
    );
    final merged =
        withDartDefines(original, {'X': '1'}) as DartJitSnapshotBuildTarget;
    expect(merged.outputPath, 'out/app.jit');
    expect(merged.trainingArguments, ['--warm']);
    expect(merged.verbosity, DartVerbosity.error);
    expect(merged.defines.keys, contains('X'));
  });
}
