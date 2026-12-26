import 'package:pulumi/pulumi.dart' as pulumi;

import 'target.dart';

/// When to run the `build_runner build` pre-step.
enum DartBuildRunnerMode {
  /// Run only when `build_runner` appears in the resolved
  /// `.dart_tool/package_config.json`.
  auto,

  /// Always run `build_runner build`.
  always,

  /// Never run `build_runner`.
  never,
}

/// When to run the `pub get` pre-step.
///
/// For Flutter targets this maps to `--pub`/`--no-pub` instead of a
/// separate command (`auto` omits the flag, keeping Flutter's default).
enum DartPubGetMode {
  /// Dart: run `pub get` only when no package config is resolved.
  /// Flutter: omit the flag (Flutter runs `pub get` by default).
  auto,

  /// Always run `pub get` (or pass `--pub` to Flutter).
  always,

  /// Never run `pub get` (or pass `--no-pub` to Flutter).
  never,
}

/// Whether to hash the working directory into the build trigger.
enum DartDigestMode {
  /// Hash all build inputs (see `dartBuildSourceDigest`) and rebuild when
  /// they change.
  auto,

  /// Do not hash; rely on [DartBuildArgs.triggers] (or run once).
  off,
}

/// Settings for a DartBuild local build.
class DartBuildArgs {
  /// What to build. Required.
  final DartBuildTarget target;

  /// Directory the build runs in (the package directory). Relative paths
  /// are resolved against the Pulumi project root (see `pulumi.projectPath`)
  /// so the build lands in the same place regardless of the working
  /// directory providers happen to run from.
  final String workingDirectory;

  /// Dart SDK executable. Resolved from the running executable or `PATH`
  /// when omitted; a sibling of [flutterExecutable] is preferred when set.
  final String? dartExecutable;

  /// Flutter SDK executable, required for Flutter targets. Resolved from
  /// `PATH`, a sibling of [dartExecutable], or FVM when omitted.
  final String? flutterExecutable;

  /// `pub get` pre-step behaviour.
  final DartPubGetMode pubGet;

  /// `build_runner build` pre-step behaviour.
  final DartBuildRunnerMode buildRunner;

  /// Extra arguments appended to the `build_runner build` command.
  final List<String> buildRunnerArguments;

  /// Environment variables for the build process.
  final pulumi.Input<Map<String, String>>? environment;

  /// Escape-hatch arguments appended to the build command, for CLI flags
  /// without a typed equivalent. Each entry is quoted as a single shell
  /// argument.
  final List<String> additionalArguments;

  /// Shell snippets run (verbatim) after `pub get` and before
  /// `build_runner`/compile. Custom codegen hooks belong here.
  final List<String> preCommands;

  /// Shell snippets run (verbatim) after a successful compile, before
  /// archiving.
  final List<String> postCommands;

  /// Extra trigger values merged with the source digest. Any change
  /// re-runs the build.
  final pulumi.Input<List<dynamic>>? triggers;

  /// Source-digest behaviour. See [DartDigestMode].
  final DartDigestMode digest;

  /// Whether to expose the build output as a Pulumi archive asset.
  /// When false the build still runs and the component's `outputPath`
  /// output names the result on disk.
  final bool archive;

  /// Archive file created beside the output. Defaults derive from the
  /// target (see `defaultDartBuildArchivePath`).
  final String? archivePath;

  /// Optional `assetPaths` globs returned as individual assets alongside
  /// the archive.
  final List<String>? assetPaths;

  /// Run `rm -rf` on the output/archive when the component is destroyed.
  final bool cleanOnDelete;

  /// Timeouts applied to the underlying local command (create/update).
  final pulumi.CustomTimeouts? customTimeouts;

  /// Interpreter for the build shell script. Defaults to the command
  /// provider's (`/bin/sh -c` on POSIX). Required on Windows, where the
  /// default `cmd` cannot run the POSIX script (e.g. point it at Git Bash).
  final List<String>? interpreter;

  const DartBuildArgs({
    required this.target,
    this.workingDirectory = '.',
    this.dartExecutable,
    this.flutterExecutable,
    this.pubGet = DartPubGetMode.auto,
    this.buildRunner = DartBuildRunnerMode.auto,
    this.buildRunnerArguments = const [],
    this.environment,
    this.additionalArguments = const [],
    this.preCommands = const [],
    this.postCommands = const [],
    this.triggers,
    this.digest = DartDigestMode.auto,
    this.archive = true,
    this.archivePath,
    this.assetPaths,
    this.cleanOnDelete = false,
    this.customTimeouts,
    this.interpreter,
  });

  /// Archive file this build will create, or `null` when [archive] is off.
  String? get resolvedArchivePath =>
      archive ? archivePath ?? defaultDartBuildArchivePath(target) : null;

  /// Copies these args, overriding the given fields.
  DartBuildArgs copyWith({
    DartBuildTarget? target,
    String? workingDirectory,
    String? dartExecutable,
    String? flutterExecutable,
    DartPubGetMode? pubGet,
    DartBuildRunnerMode? buildRunner,
    List<String>? buildRunnerArguments,
    pulumi.Input<Map<String, String>>? environment,
    List<String>? additionalArguments,
    List<String>? preCommands,
    List<String>? postCommands,
    pulumi.Input<List<dynamic>>? triggers,
    DartDigestMode? digest,
    bool? archive,
    String? archivePath,
    List<String>? assetPaths,
    bool? cleanOnDelete,
    pulumi.CustomTimeouts? customTimeouts,
    List<String>? interpreter,
  }) => DartBuildArgs(
    target: target ?? this.target,
    workingDirectory: workingDirectory ?? this.workingDirectory,
    dartExecutable: dartExecutable ?? this.dartExecutable,
    flutterExecutable: flutterExecutable ?? this.flutterExecutable,
    pubGet: pubGet ?? this.pubGet,
    buildRunner: buildRunner ?? this.buildRunner,
    buildRunnerArguments: buildRunnerArguments ?? this.buildRunnerArguments,
    environment: environment ?? this.environment,
    additionalArguments: additionalArguments ?? this.additionalArguments,
    preCommands: preCommands ?? this.preCommands,
    postCommands: postCommands ?? this.postCommands,
    triggers: triggers ?? this.triggers,
    digest: digest ?? this.digest,
    archive: archive ?? this.archive,
    archivePath: archivePath ?? this.archivePath,
    assetPaths: assetPaths ?? this.assetPaths,
    cleanOnDelete: cleanOnDelete ?? this.cleanOnDelete,
    customTimeouts: customTimeouts ?? this.customTimeouts,
    interpreter: interpreter ?? this.interpreter,
  );
}
