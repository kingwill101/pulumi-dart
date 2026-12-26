import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  group('dart compile exe', () {
    test('uses and quotes the selected Dart executable', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.executable(
          entryPoint: "backend/bin/server's.dart",
          outputPath: 'build deploy/bin/server',
          targetOs: DartBuildOs.linux,
          targetArch: DartBuildArch.arm64,
        ),
        dartExecutable: '/opt/fvm versions/3.11/bin/dart',
      );

      expect(script, contains("'/opt/fvm versions/3.11/bin/dart' compile exe"));
      expect(script, contains("'backend/bin/server'\"'\"'s.dart'"));
      expect(script, contains("--target-arch='arm64'"));
      expect(script, contains("-o 'build deploy/bin/server'"));
      expect(
        script,
        contains("tar -czf 'build deploy.tar.gz' -C 'build deploy' ."),
      );
    });

    test('omits target flags when os/arch are null and honours defines', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.executable(
          entryPoint: 'bin/server.dart',
          targetOs: null,
          targetArch: null,
          defines: {'GREETING': 'hello world'},
          enableAsserts: true,
        ),
        dartExecutable: 'dart',
        resolvedDefines: {'GREETING': 'hello world'},
      );

      expect(script, isNot(contains('--target-os')));
      expect(script, contains("'-DGREETING=hello world'"));
      expect(script, contains('--enable-asserts'));
    });

    test('rejects unsafe output paths', () {
      expect(
        () => DartBuildTarget.executable(
          entryPoint: 'bin/server.dart',
          outputPath: '../escape/server',
        ),
        throwsArgumentError,
      );
      expect(
        () => DartBuildTarget.executable(
          entryPoint: 'bin/server.dart',
          outputPath: '.',
        ),
        throwsArgumentError,
      );
    });
  });

  group('dart compile frontends', () {
    final targets = <String, DartBuildTarget Function()>{
      'aot-snapshot': () => DartBuildTarget.aotSnapshot(
        entryPoint: 'bin/main.dart',
        outputPath: 'build/out',
      ),
      'jit-snapshot': () => DartBuildTarget.jitSnapshot(
        entryPoint: 'bin/main.dart',
        outputPath: 'build/out',
        trainingArguments: ['--warm-up'],
      ),
      'kernel': () => DartBuildTarget.kernel(
        entryPoint: 'bin/main.dart',
        outputPath: 'build/out',
        linkPlatform: false,
      ),
      'js': () => DartBuildTarget.javascript(
        entryPoint: 'bin/main.dart',
        outputPath: 'build/out.js',
      ),
      'wasm': () => DartBuildTarget.webAssembly(
        entryPoint: 'bin/main.dart',
        outputPath: 'build/out.wasm',
      ),
    };

    for (final entry in targets.entries) {
      test('renders dart compile ${entry.key}', () {
        final script = renderDartBuildScript(
          target: entry.value(),
          dartExecutable: 'dart',
          archivePath: 'build/out.tar.gz',
          additionalArguments: ['--verbose'],
        );

        expect(script, contains("'dart' compile ${entry.key}"));
        expect(script, contains("'--verbose'"));
        expect(script, contains("tar -czf 'build/out.tar.gz'"));
      });
    }

    test('jit training arguments follow the entry point', () {
      final script = renderDartBuildScript(
        target: targets['jit-snapshot']!(),
        dartExecutable: 'dart',
      );
      expect(script, contains("'bin/main.dart' '--warm-up'"));
    });

    test('js renders optimisation level and validates its range', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.javascript(
          entryPoint: 'web/main.dart',
          optimizationLevel: 4,
          sourceMaps: false,
        ),
        dartExecutable: 'dart',
      );
      expect(script, contains("'-O4'"));
      expect(script, contains('--no-source-maps'));
      expect(
        () => DartBuildTarget.javascript(
          entryPoint: 'web/main.dart',
          optimizationLevel: 5,
        ),
        throwsRangeError,
      );
    });

    test('kernel negatable flags render only when set', () {
      final script = renderDartBuildScript(
        target: targets['kernel']!(),
        dartExecutable: 'dart',
      );
      expect(script, contains('--no-link-platform'));
      expect(script, isNot(contains('--embed-sources')));
    });
  });

  group('dart build cli', () {
    test('renders a cli bundle and archives its contents', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.cli(
          entryPoint: 'bin/server.dart',
          outputDirectory: 'build/cli',
        ),
        dartExecutable: '/opt/fvm/bin/dart',
      );

      expect(
        script,
        contains(
          "'/opt/fvm/bin/dart' build cli "
          "--target='bin/server.dart' --output='build/cli'",
        ),
      );
      expect(script, contains("tar -czf 'build/cli.tar.gz' -C 'build/cli' ."));
    });

    test('omits --target when entry point is omitted', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.cli(),
        dartExecutable: 'dart',
      );
      expect(script, isNot(contains('--target=')));
      expect(script, contains("--output='build_deploy'"));
    });
  });

  group('pre-steps', () {
    test('prepends pub get and build_runner without duplicating set -eu', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.kernel(
          entryPoint: 'bin/main.dart',
          outputPath: 'build/main.dill',
        ),
        dartExecutable: '/opt/fvm/dart',
        runPubGet: true,
        runBuildRunner: true,
      );

      expect(
        script,
        startsWith(
          "set -eu\n"
          "'/opt/fvm/dart' pub get\n"
          "'/opt/fvm/dart' run build_runner build "
          '--delete-conflicting-outputs',
        ),
      );
      expect('set -eu'.allMatches(script), hasLength(1));
    });

    test('build_runner arguments are appended quoted', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.kernel(
          entryPoint: 'bin/main.dart',
          outputPath: 'build/main.dill',
        ),
        dartExecutable: 'dart',
        runBuildRunner: true,
        buildRunnerArguments: ['--config', 'prod'],
      );
      expect(script, contains("'--config' 'prod'"));
    });

    test('pre/post commands wrap the build in order', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.kernel(
          entryPoint: 'bin/main.dart',
          outputPath: 'build/main.dill',
        ),
        dartExecutable: 'dart',
        preCommands: ['echo before'],
        postCommands: ['echo after'],
      );
      expect(
        script.indexOf('echo before'),
        lessThan(script.indexOf('compile kernel')),
      );
      expect(
        script.indexOf('echo after'),
        greaterThan(script.indexOf('compile kernel')),
      );
    });
  });

  test('archive can be disabled', () {
    final script = renderDartBuildScript(
      target: DartBuildTarget.executable(entryPoint: 'bin/server.dart'),
      dartExecutable: 'dart',
      archive: false,
    );
    expect(script, isNot(contains('tar -czf')));
  });

  test('clean command removes output and archive', () {
    final target = DartBuildTarget.flutterWeb();
    expect(
      renderDartBuildCleanCommand(target, archivePath: 'build/web.tar.gz'),
      "rm -rf 'build/web' 'build/web.tar.gz'",
    );
  });

  test('default archive paths derive beside the output', () {
    expect(
      defaultDartBuildArchivePath(
        DartBuildTarget.executable(entryPoint: 'bin/server.dart'),
      ),
      'build_deploy.tar.gz',
    );
    expect(
      defaultDartBuildArchivePath(
        DartBuildTarget.javascript(
          entryPoint: 'web/main.dart',
          outputPath: 'out/main.js',
        ),
      ),
      'out.tar.gz',
    );
    expect(
      defaultDartBuildArchivePath(DartBuildTarget.flutterWeb()),
      'build/web.tar.gz',
    );
    expect(
      defaultDartBuildArchivePath(DartBuildTarget.cli()),
      'build_deploy.tar.gz',
    );
  });
}
