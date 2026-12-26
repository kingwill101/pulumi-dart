import 'package:pulumi/pulumi.dart' as pulumi;

import 'args.dart';
import 'build.dart';
import 'target.dart';

/// Fluent builder for [DartBuild].
///
/// Every setter returns the builder for chaining; either build the
/// component directly or take the assembled [DartBuildArgs] with
/// [buildArgs]:
///
/// ```dart
/// final server = DartBuildBuilder('server')
///     .executable(entryPoint: 'bin/server.dart')
///     .workingDirectory('./backend')
///     .define('GREETING', 'hello')
///     .pubGet(DartPubGetMode.always)
///     .archivePath('build/server.tar.gz')
///     .build();
/// ```
///
/// The plain `DartBuild(name, args: DartBuildArgs(...))` constructor keeps
/// working unchanged; the builder is sugar over it. Builder-level
/// [define]/[webDefine] values merge over the target's own defines,
/// regardless of call order.
class DartBuildBuilder {
  DartBuildBuilder(this._name);

  final String _name;

  DartBuildTarget? _target;
  String _workingDirectory = '.';
  String? _dartExecutable;
  String? _flutterExecutable;
  DartPubGetMode _pubGet = DartPubGetMode.auto;
  DartBuildRunnerMode _buildRunner = DartBuildRunnerMode.auto;
  final List<String> _buildRunnerArguments = [];
  pulumi.Input<Map<String, String>>? _environment;
  final List<String> _additionalArguments = [];
  final List<String> _preCommands = [];
  final List<String> _postCommands = [];
  final Map<String, Object?> _defines = {};
  final Map<String, Object?> _webDefines = {};
  pulumi.Input<List<dynamic>>? _triggers;
  DartDigestMode _digest = DartDigestMode.auto;
  bool _archive = true;
  String? _archivePath;
  List<String>? _assetPaths;
  bool _cleanOnDelete = false;
  pulumi.CustomTimeouts? _customTimeouts;
  List<String>? _interpreter;

  /// Sets the build target directly.
  DartBuildBuilder target(DartBuildTarget target) {
    _target = target;
    return this;
  }

  /// `dart compile exe` target. See [DartBuildTarget.executable].
  DartBuildBuilder executable({
    required String entryPoint,
    String outputPath = 'build_deploy/bin/server',
    DartBuildOs? targetOs = DartBuildOs.linux,
    DartBuildArch? targetArch = DartBuildArch.x64,
    String? targetSanitizer,
    Map<String, Object?> defines = const {},
    bool enableAsserts = false,
    String? packages,
    String? saveDebuggingInfo,
    String? depfile,
    DartVerbosity? verbosity,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.executable(
      entryPoint: entryPoint,
      outputPath: outputPath,
      targetOs: targetOs,
      targetArch: targetArch,
      targetSanitizer: targetSanitizer,
      defines: defines,
      enableAsserts: enableAsserts,
      packages: packages,
      saveDebuggingInfo: saveDebuggingInfo,
      depfile: depfile,
      verbosity: verbosity,
      arguments: arguments,
    ),
  );

  /// `dart compile aot-snapshot` target. See [DartBuildTarget.aotSnapshot].
  DartBuildBuilder aotSnapshot({
    required String entryPoint,
    String outputPath = 'build_deploy/bin/app.aot',
    DartBuildOs? targetOs = DartBuildOs.linux,
    DartBuildArch? targetArch = DartBuildArch.x64,
    String? targetSanitizer,
    Map<String, Object?> defines = const {},
    bool enableAsserts = false,
    String? packages,
    String? saveDebuggingInfo,
    String? depfile,
    DartVerbosity? verbosity,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.aotSnapshot(
      entryPoint: entryPoint,
      outputPath: outputPath,
      targetOs: targetOs,
      targetArch: targetArch,
      targetSanitizer: targetSanitizer,
      defines: defines,
      enableAsserts: enableAsserts,
      packages: packages,
      saveDebuggingInfo: saveDebuggingInfo,
      depfile: depfile,
      verbosity: verbosity,
      arguments: arguments,
    ),
  );

  /// `dart compile jit-snapshot` target. See [DartBuildTarget.jitSnapshot].
  DartBuildBuilder jitSnapshot({
    required String entryPoint,
    String outputPath = 'build_deploy/bin/app.jit',
    Map<String, Object?> defines = const {},
    bool enableAsserts = false,
    String? packages,
    String? depfile,
    DartVerbosity? verbosity,
    List<String> trainingArguments = const [],
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.jitSnapshot(
      entryPoint: entryPoint,
      outputPath: outputPath,
      defines: defines,
      enableAsserts: enableAsserts,
      packages: packages,
      depfile: depfile,
      verbosity: verbosity,
      trainingArguments: trainingArguments,
      arguments: arguments,
    ),
  );

  /// `dart compile kernel` target. See [DartBuildTarget.kernel].
  DartBuildBuilder kernel({
    required String entryPoint,
    String outputPath = 'build_deploy/bin/app.dill',
    Map<String, Object?> defines = const {},
    bool? linkPlatform,
    bool? embedSources,
    String? packages,
    String? depfile,
    DartVerbosity? verbosity,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.kernel(
      entryPoint: entryPoint,
      outputPath: outputPath,
      defines: defines,
      linkPlatform: linkPlatform,
      embedSources: embedSources,
      packages: packages,
      depfile: depfile,
      verbosity: verbosity,
      arguments: arguments,
    ),
  );

  /// `dart compile js` target. See [DartBuildTarget.javascript].
  DartBuildBuilder javascript({
    required String entryPoint,
    String outputPath = 'build_deploy/web/main.js',
    int optimizationLevel = 2,
    bool minify = false,
    bool csp = false,
    bool sourceMaps = true,
    bool enableAsserts = false,
    Map<String, Object?> defines = const {},
    String? packages,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.javascript(
      entryPoint: entryPoint,
      outputPath: outputPath,
      optimizationLevel: optimizationLevel,
      minify: minify,
      csp: csp,
      sourceMaps: sourceMaps,
      enableAsserts: enableAsserts,
      defines: defines,
      packages: packages,
      arguments: arguments,
    ),
  );

  /// `dart compile wasm` target. See [DartBuildTarget.webAssembly].
  DartBuildBuilder webAssembly({
    required String entryPoint,
    String outputPath = 'build_deploy/web/main.wasm',
    bool sourceMaps = true,
    bool enableAsserts = false,
    bool verbose = false,
    Map<String, Object?> defines = const {},
    String? depfile,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.webAssembly(
      entryPoint: entryPoint,
      outputPath: outputPath,
      sourceMaps: sourceMaps,
      enableAsserts: enableAsserts,
      verbose: verbose,
      defines: defines,
      depfile: depfile,
      arguments: arguments,
    ),
  );

  /// `dart build cli` target. See [DartBuildTarget.cli].
  DartBuildBuilder cli({
    String? entryPoint,
    String outputDirectory = 'build_deploy',
    bool enableAsserts = false,
    String? packages,
    String? depfile,
    DartVerbosity? verbosity,
    String? targetSanitizer,
    DartBuildOs? targetOs,
    DartBuildArch? targetArch,
    String? rootPackage,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.cli(
      entryPoint: entryPoint,
      outputDirectory: outputDirectory,
      enableAsserts: enableAsserts,
      packages: packages,
      depfile: depfile,
      verbosity: verbosity,
      targetSanitizer: targetSanitizer,
      targetOs: targetOs,
      targetArch: targetArch,
      rootPackage: rootPackage,
      arguments: arguments,
    ),
  );

  /// `flutter build web` target. See [DartBuildTarget.flutterWeb].
  DartBuildBuilder flutterWeb({
    String entryPoint = 'lib/main.dart',
    String outputPath = 'build/web',
    FlutterBuildMode mode = FlutterBuildMode.release,
    String? buildName,
    String? buildNumber,
    Map<String, Object?> dartDefines = const {},
    List<String> dartDefineFiles = const [],
    Map<String, Object?> webDefines = const {},
    List<String> webDefineFiles = const [],
    String? baseHref,
    String? staticAssetsUrl,
    bool? webResourcesCdn,
    int? optimizationLevel,
    bool? sourceMaps,
    bool csp = false,
    bool? nativeNullAssertions,
    bool? treeShakeIcons,
    bool wasm = false,
    bool? stripWasm,
    bool? wasmDryRun,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.flutterWeb(
      entryPoint: entryPoint,
      outputPath: outputPath,
      mode: mode,
      buildName: buildName,
      buildNumber: buildNumber,
      dartDefines: dartDefines,
      dartDefineFiles: dartDefineFiles,
      webDefines: webDefines,
      webDefineFiles: webDefineFiles,
      baseHref: baseHref,
      staticAssetsUrl: staticAssetsUrl,
      webResourcesCdn: webResourcesCdn,
      optimizationLevel: optimizationLevel,
      sourceMaps: sourceMaps,
      csp: csp,
      nativeNullAssertions: nativeNullAssertions,
      treeShakeIcons: treeShakeIcons,
      wasm: wasm,
      stripWasm: stripWasm,
      wasmDryRun: wasmDryRun,
      arguments: arguments,
    ),
  );

  /// `flutter build bundle` target. See [DartBuildTarget.flutterBundle].
  DartBuildBuilder flutterBundle({
    String entryPoint = 'lib/main.dart',
    String outputPath = 'build/flutter_assets',
    FlutterBuildMode mode = FlutterBuildMode.debug,
    String? buildName,
    String? buildNumber,
    Map<String, Object?> dartDefines = const {},
    List<String> dartDefineFiles = const [],
    String? depfile,
    FlutterTargetPlatform? targetPlatform,
    bool? trackWidgetCreation,
    List<String> arguments = const [],
  }) => target(
    DartBuildTarget.flutterBundle(
      entryPoint: entryPoint,
      outputPath: outputPath,
      mode: mode,
      buildName: buildName,
      buildNumber: buildNumber,
      dartDefines: dartDefines,
      dartDefineFiles: dartDefineFiles,
      depfile: depfile,
      targetPlatform: targetPlatform,
      trackWidgetCreation: trackWidgetCreation,
      arguments: arguments,
    ),
  );

  /// Directory the build runs in.
  DartBuildBuilder workingDirectory(String value) {
    _workingDirectory = value;
    return this;
  }

  /// Dart SDK executable override.
  DartBuildBuilder dartExecutable(String? value) {
    _dartExecutable = value;
    return this;
  }

  /// Flutter SDK executable override.
  DartBuildBuilder flutterExecutable(String? value) {
    _flutterExecutable = value;
    return this;
  }

  /// `pub get` pre-step behaviour.
  DartBuildBuilder pubGet(DartPubGetMode value) {
    _pubGet = value;
    return this;
  }

  /// `build_runner build` pre-step behaviour.
  DartBuildBuilder buildRunner(
    DartBuildRunnerMode value, {
    List<String> arguments = const [],
  }) {
    _buildRunner = value;
    _buildRunnerArguments
      ..clear()
      ..addAll(arguments);
    return this;
  }

  /// Appends an argument to the `build_runner build` command.
  DartBuildBuilder buildRunnerArgument(String value) {
    _buildRunnerArguments.add(value);
    return this;
  }

  /// Environment variables for the build process.
  DartBuildBuilder environment(pulumi.Input<Map<String, String>>? value) {
    _environment = value;
    return this;
  }

  /// Adds one builder-level dart-define (`-Dkey=value` /
  /// `--dart-define=key=value`). Values may be plain strings, inputs, or
  /// outputs. Merged over the target's defines at [buildArgs] time.
  DartBuildBuilder define(String key, Object? value) {
    _defines[key] = value;
    return this;
  }

  /// Adds several builder-level dart-defines. See [define].
  DartBuildBuilder defines(Map<String, Object?> values) {
    _defines.addAll(values);
    return this;
  }

  /// Adds one web-only dart-define (Flutter web `--web-define`).
  DartBuildBuilder webDefine(String key, Object? value) {
    _webDefines[key] = value;
    return this;
  }

  /// Adds several web-only dart-defines. See [webDefine].
  DartBuildBuilder webDefines(Map<String, Object?> values) {
    _webDefines.addAll(values);
    return this;
  }

  /// Appends one escape-hatch argument to the build command.
  DartBuildBuilder additionalArgument(String value) {
    _additionalArguments.add(value);
    return this;
  }

  /// Replaces the escape-hatch build arguments.
  DartBuildBuilder additionalArguments(List<String> values) {
    _additionalArguments
      ..clear()
      ..addAll(values);
    return this;
  }

  /// Appends one shell snippet run before the build.
  DartBuildBuilder preCommand(String value) {
    _preCommands.add(value);
    return this;
  }

  /// Appends one shell snippet run after a successful build.
  DartBuildBuilder postCommand(String value) {
    _postCommands.add(value);
    return this;
  }

  /// Extra trigger values merged with the source digest.
  DartBuildBuilder triggers(pulumi.Input<List<dynamic>>? value) {
    _triggers = value;
    return this;
  }

  /// Source-digest behaviour.
  DartBuildBuilder digest(DartDigestMode value) {
    _digest = value;
    return this;
  }

  /// Turns the automatic source digest off (see [triggers]).
  DartBuildBuilder disableDigest() {
    _digest = DartDigestMode.off;
    return this;
  }

  /// Whether to expose the output as a Pulumi archive asset.
  DartBuildBuilder archive(bool value) {
    _archive = value;
    return this;
  }

  /// Archive file created beside the output.
  DartBuildBuilder archivePath(String value) {
    _archivePath = value;
    return this;
  }

  /// `assetPaths` globs returned as individual assets.
  DartBuildBuilder assetPaths(List<String> value) {
    _assetPaths = value;
    return this;
  }

  /// `rm -rf` the output/archive on destroy.
  DartBuildBuilder cleanOnDelete(bool value) {
    _cleanOnDelete = value;
    return this;
  }

  /// Timeouts for the underlying local command.
  DartBuildBuilder customTimeouts(pulumi.CustomTimeouts? value) {
    _customTimeouts = value;
    return this;
  }

  /// Shell interpreter override (required on Windows).
  DartBuildBuilder interpreter(List<String> value) {
    _interpreter = value;
    return this;
  }

  /// Assembles the [DartBuildArgs] for this builder.
  ///
  /// Throws a [StateError] when no target was set, or when builder-level
  /// defines were given for a target that cannot take them
  /// (`dart build cli`).
  DartBuildArgs buildArgs() {
    final target = _target;
    if (target == null) {
      throw StateError(
        'DartBuildBuilder requires a target: call .executable(...), '
        '.flutterWeb(...), or .target(...) before .build()',
      );
    }
    return DartBuildArgs(
      target: (_defines.isEmpty && _webDefines.isEmpty)
          ? target
          : withDartDefines(target, _defines, webDefines: _webDefines),
      workingDirectory: _workingDirectory,
      dartExecutable: _dartExecutable,
      flutterExecutable: _flutterExecutable,
      pubGet: _pubGet,
      buildRunner: _buildRunner,
      buildRunnerArguments: List.unmodifiable(_buildRunnerArguments),
      environment: _environment,
      additionalArguments: List.unmodifiable(_additionalArguments),
      preCommands: List.unmodifiable(_preCommands),
      postCommands: List.unmodifiable(_postCommands),
      triggers: _triggers,
      digest: _digest,
      archive: _archive,
      archivePath: _archivePath,
      assetPaths: _assetPaths == null ? null : List.unmodifiable(_assetPaths!),
      cleanOnDelete: _cleanOnDelete,
      customTimeouts: _customTimeouts,
      interpreter: _interpreter == null
          ? null
          : List.unmodifiable(_interpreter!),
    );
  }

  /// Creates the [DartBuild] component.
  DartBuild build({pulumi.ComponentResourceOptions? options}) =>
      DartBuild(_name, args: buildArgs(), options: options);
}
