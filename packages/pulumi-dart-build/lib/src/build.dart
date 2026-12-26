import 'dart:io';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_command/local.dart' as commandlocal;

import 'args.dart';
import 'executable.dart';
import 'pre_steps.dart';
import 'script.dart';
import 'source_digest.dart';
import 'target.dart';

/// Builds a Dart or Flutter target locally and exposes the result.
///
/// A component over `command:local:Command`: the build runs on
/// create/update and re-runs whenever the source digest (or any explicit
/// trigger) changes. Set `DartBuildArgs.archive` to consume the output as a
/// Pulumi archive asset, or leave the output on disk and use
/// [outputPath] from downstream local steps.
///
/// Builds are local by construction and the generated script is POSIX
/// shell; on Windows pass `DartBuildArgs.interpreter` (e.g. Git Bash) or
/// the constructor throws instead of emitting an unrunnable script.
class DartBuild extends pulumi.ComponentResource {
  /// Pulumi archive asset containing the build output tree.
  late final pulumi.Output<dynamic> archive;

  /// Individual assets from `DartBuildArgs.assetPaths`, when configured.
  late final pulumi.Output<Map<String, dynamic>?> assets;

  /// Standard output from the underlying local build command.
  late final pulumi.Output<String> stdout;

  /// Standard error from the underlying local build command.
  late final pulumi.Output<String> stderr;

  /// Build output path, relative to the working directory unless absolute.
  /// Known statically, before the build runs.
  late final pulumi.Output<String> outputPath;

  DartBuild(
    String name, {
    required DartBuildArgs args,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'dart:build:DartBuild',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    if (Platform.isWindows && args.interpreter == null) {
      throw StateError(
        'DartBuild renders a POSIX shell script, which the default Windows '
        'interpreter (cmd) cannot run. Pass DartBuildArgs.interpreter '
        '(for example Git Bash) to build on Windows.',
      );
    }
    if (args.archivePath != null && args.archivePath!.contains('..')) {
      throw ArgumentError.value(
        args.archivePath,
        'archivePath',
        'Archive paths must not contain ".." segments',
      );
    }

    final target = args.target;
    // Provider plugins may run from a different working directory than the
    // program (e.g. its bin/ directory), so absolutize against the project
    // root: every filesystem use below (digest, FVM lookup, pub get /
    // build_runner detection, and the command's dir) resolves identically.
    final workingDirectory = pulumi.projectPath(args.workingDirectory);
    final isFlutter =
        target is FlutterWebBuildTarget || target is FlutterBundleBuildTarget;

    final dartExecutable = resolveDartExecutable(
      args.dartExecutable,
      flutterExecutable: args.flutterExecutable,
    );
    final flutterExecutable = isFlutter
        ? resolveFlutterExecutable(
            args.flutterExecutable,
            dartExecutable: dartExecutable,
            workingDirectory: workingDirectory,
          )
        : null;

    final runPubGet =
        !isFlutter &&
        shouldRunPubGet(args.pubGet, workingDirectory: workingDirectory);
    final pubFlag = isFlutter ? flutterPubFlag(args.pubGet) : null;
    final runBuildRunner = shouldRunBuildRunner(
      args.buildRunner,
      workingDirectory: workingDirectory,
    );
    final archivePath = args.resolvedArchivePath;

    String renderWithDefines(
      Map<String, String> defines,
      Map<String, String> webDefines,
    ) => renderDartBuildScript(
      target: target,
      dartExecutable: dartExecutable,
      flutterExecutable: flutterExecutable,
      resolvedDefines: defines,
      resolvedWebDefines: webDefines,
      runPubGet: runPubGet,
      runBuildRunner: runBuildRunner,
      buildRunnerArguments: args.buildRunnerArguments,
      pubFlag: pubFlag,
      archive: args.archive,
      archivePath: archivePath,
      additionalArguments: args.additionalArguments,
      preCommands: args.preCommands,
      postCommands: args.postCommands,
    );

    final pulumi.Input<String> scriptInput;
    final defines = target.defines;
    final webDefines = target.webDefines;
    if (defines.isEmpty && webDefines.isEmpty) {
      scriptInput = renderWithDefines(const {}, const {}).input();
    } else {
      final defineKeys = defines.keys.toList();
      final webDefineKeys = webDefines.keys.toList();
      final combined = pulumi.Output.all([
        for (final value in defines.values) value.toOutput(),
        for (final value in webDefines.values) value.toOutput(),
      ]);
      scriptInput = pulumi.Input.fromOutput(
        combined.apply<String>((values) {
          final resolved = <String, String>{
            for (var i = 0; i < defineKeys.length; i++)
              defineKeys[i]: values[i],
          };
          final resolvedWeb = <String, String>{
            for (var i = 0; i < webDefineKeys.length; i++)
              webDefineKeys[i]: values[defineKeys.length + i],
          };
          return renderWithDefines(resolved, resolvedWeb);
        }),
      );
    }

    final digestIgnoredPaths = [target.outputPath, ?archivePath];
    final digestTrigger = args.digest == DartDigestMode.auto
        ? dartBuildSourceDigest(
            workingDirectory,
            ignoredPaths: digestIgnoredPaths,
          )
        : null;

    final pulumi.Input<List<dynamic>>? resolvedTriggers;
    if (args.triggers == null) {
      resolvedTriggers = digestTrigger == null ? null : [digestTrigger].input();
    } else if (digestTrigger == null) {
      resolvedTriggers = args.triggers;
    } else {
      resolvedTriggers = pulumi.Input.fromOutput(
        args.triggers!.toOutput().apply<List<dynamic>>(
          (extra) => [digestTrigger, ...extra],
        ),
      );
    }

    final build = commandlocal.Command(
      '$name-local-build',
      args: commandlocal.CommandArgs(
        dir: workingDirectory.input(),
        create: scriptInput,
        update: scriptInput,
        delete: args.cleanOnDelete
            ? renderDartBuildCleanCommand(
                target,
                archivePath: archivePath,
              ).input()
            : null,
        archivePaths: archivePath == null ? null : [archivePath].input(),
        assetPaths: args.assetPaths?.input(),
        triggers: resolvedTriggers,
        environment: args.environment,
        interpreter: args.interpreter?.input(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        customTimeouts: args.customTimeouts,
      ),
    );

    archive = build.archive;
    assets = build.assets;
    stdout = build.stdout;
    stderr = build.stderr;
    outputPath = pulumi.Output.create(target.outputPath);

    registerOutputs({
      'archive': archive,
      'assets': assets,
      'stdout': stdout,
      'stderr': stderr,
      'outputPath': outputPath,
    });
  }
}
