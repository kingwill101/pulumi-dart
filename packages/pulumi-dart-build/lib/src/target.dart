import 'package:pulumi/pulumi.dart' as pulumi;

/// Operating systems accepted by `dart compile`/`dart build cli`
/// `--target-os`.
enum DartBuildOs { android, fuchsia, ios, linux, macos, windows }

/// Architectures accepted by `dart compile`/`dart build cli`
/// `--target-arch`.
enum DartBuildArch { arm, arm64, ia32, riscv32, riscv64, x64 }

/// Compilation verbosity accepted by the `dart compile` frontends and
/// `dart build cli` `--verbosity`.
enum DartVerbosity { error, warning, info, all }

/// Build modes accepted by `flutter build`.
enum FlutterBuildMode { debug, profile, release }

/// Target platforms accepted by `flutter build bundle --target-platform`.
enum FlutterTargetPlatform {
  androidArm('android-arm'),
  androidArm64('android-arm64'),
  androidX64('android-x64'),
  ios('ios'),
  darwin('darwin'),
  linuxX64('linux-x64'),
  linuxArm64('linux-arm64'),
  linuxRiscv64('linux-riscv64'),
  windowsX64('windows-x64'),
  windowsArm64('windows-arm64');

  const FlutterTargetPlatform(this.command);

  /// Wire value passed to `--target-platform`.
  final String command;
}

/// Normalises user-supplied dart-define values into inputs.
///
/// Values may be plain strings, [pulumi.Input]s, or [pulumi.Output]s, so
/// e.g. `{'APP_ID': resource.id}` and `{'APP_ID': 'abc'.input()}` both work.
Map<String, pulumi.Input<String>> normalizeDartDefines(
  Map<String, Object?>? defines,
) {
  if (defines == null || defines.isEmpty) {
    return const <String, pulumi.Input<String>>{};
  }
  final normalized = <String, pulumi.Input<String>>{};
  for (final entry in defines.entries) {
    _validateDefineKey(entry.key);
    normalized[entry.key] = pulumi.Input.asInput<String>(entry.value);
  }
  return normalized;
}

void _validateDefineKey(String key) {
  if (key.isEmpty || key.contains('=') || key.contains(RegExp(r'\s'))) {
    throw ArgumentError.value(
      key,
      'dartDefines',
      'Define keys must be non-empty and contain no "=" or whitespace',
    );
  }
}

void _validateOutputPath(String path, String name) {
  if (path.trim().isEmpty || path == '.' || path == '/') {
    throw ArgumentError.value(
      path,
      name,
      'Output paths must name a file or directory below (or above) the '
      'working directory, never "." or "/"',
    );
  }
  final segments = path.split('/');
  if (segments.contains('..')) {
    throw ArgumentError.value(
      path,
      name,
      'Output paths must not contain ".." segments; the build cleans its '
      'output before compiling',
    );
  }
}

void _validateOptimizationLevel(int level, String name) {
  if (level < 0 || level > 4) {
    throw RangeError.range(level, 0, 4, name);
  }
}

/// The artifact a DartBuild component produces.
///
/// Use the factory constructors, e.g. `DartBuildTarget.executable(...)`,
/// `DartBuildTarget.javascript(...)`, or
/// `DartBuildTarget.flutterWeb(...)`. Entry point lives on the target:
/// `dart compile` takes it positionally, `dart build cli`/Flutter take
/// `--target`, and only `dart build cli` may omit it (when `bin/` holds a
/// single Dart file).
sealed class DartBuildTarget {
  const DartBuildTarget();

  /// Builds a self-contained executable with `dart compile exe`.
  factory DartBuildTarget.executable({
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
  }) => DartExecutableBuildTarget(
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
  );

  /// Builds an AOT snapshot with `dart compile aot-snapshot`
  /// (run with `dartaotruntime`).
  factory DartBuildTarget.aotSnapshot({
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
  }) => DartAotSnapshotBuildTarget(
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
  );

  /// Builds a JIT snapshot with `dart compile jit-snapshot`.
  ///
  /// [trainingArguments] are passed positionally after the entry point and
  /// run once to warm the snapshot.
  factory DartBuildTarget.jitSnapshot({
    required String entryPoint,
    String outputPath = 'build_deploy/bin/app.jit',
    Map<String, Object?> defines = const {},
    bool enableAsserts = false,
    String? packages,
    String? depfile,
    DartVerbosity? verbosity,
    List<String> trainingArguments = const [],
    List<String> arguments = const [],
  }) => DartJitSnapshotBuildTarget(
    entryPoint: entryPoint,
    outputPath: outputPath,
    defines: defines,
    enableAsserts: enableAsserts,
    packages: packages,
    depfile: depfile,
    verbosity: verbosity,
    trainingArguments: trainingArguments,
    arguments: arguments,
  );

  /// Builds a kernel snapshot with `dart compile kernel`.
  factory DartBuildTarget.kernel({
    required String entryPoint,
    String outputPath = 'build_deploy/bin/app.dill',
    Map<String, Object?> defines = const {},
    bool? linkPlatform,
    bool? embedSources,
    String? packages,
    String? depfile,
    DartVerbosity? verbosity,
    List<String> arguments = const [],
  }) => DartKernelBuildTarget(
    entryPoint: entryPoint,
    outputPath: outputPath,
    defines: defines,
    linkPlatform: linkPlatform,
    embedSources: embedSources,
    packages: packages,
    depfile: depfile,
    verbosity: verbosity,
    arguments: arguments,
  );

  /// Compiles to JavaScript with `dart compile js`.
  ///
  /// Produces the output file plus a `.js.map` sidecar unless
  /// [sourceMaps] is false.
  factory DartBuildTarget.javascript({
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
  }) {
    _validateOptimizationLevel(optimizationLevel, 'optimizationLevel');
    return DartJavascriptBuildTarget(
      entryPoint: entryPoint,
      outputPath: outputPath,
      optimizationLevel: optimizationLevel,
      minify: minify,
      csp: csp,
      sourceMaps: sourceMaps,
      enableAsserts: enableAsserts,
      defines: normalizeDartDefines(defines),
      packages: packages,
      arguments: arguments,
    );
  }

  /// Compiles to WebAssembly/WasmGC with `dart compile wasm`.
  ///
  /// Produces a `.wasm` module plus its `.mjs` loader (and a source map
  /// unless [sourceMaps] is false).
  factory DartBuildTarget.webAssembly({
    required String entryPoint,
    String outputPath = 'build_deploy/web/main.wasm',
    bool sourceMaps = true,
    bool enableAsserts = false,
    bool verbose = false,
    Map<String, Object?> defines = const {},
    String? depfile,
    List<String> arguments = const [],
  }) => DartWebAssemblyBuildTarget(
    entryPoint: entryPoint,
    outputPath: outputPath,
    sourceMaps: sourceMaps,
    enableAsserts: enableAsserts,
    verbose: verbose,
    defines: defines,
    depfile: depfile,
    arguments: arguments,
  );

  /// Builds a CLI bundle with `dart build cli`.
  ///
  /// Output lands in `<outputDirectory>/bundle/` (`bin/`, `lib/`).
  /// [entryPoint] may be omitted when `bin/` holds a single Dart file.
  factory DartBuildTarget.cli({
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
  }) => DartCliBuildTarget(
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
  );

  /// Builds a Flutter web app with `flutter build web`.
  factory DartBuildTarget.flutterWeb({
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
  }) {
    if (optimizationLevel != null) {
      _validateOptimizationLevel(optimizationLevel, 'optimizationLevel');
    }
    if (baseHref != null &&
        !(baseHref.startsWith('/') && baseHref.endsWith('/'))) {
      throw ArgumentError.value(
        baseHref,
        'baseHref',
        'Must start and end with a slash, e.g. "/app/"',
      );
    }
    return FlutterWebBuildTarget(
      entryPoint: entryPoint,
      outputPath: outputPath,
      mode: mode,
      buildName: buildName,
      buildNumber: buildNumber,
      dartDefines: normalizeDartDefines(dartDefines),
      dartDefineFiles: dartDefineFiles,
      webDefines: normalizeDartDefines(webDefines),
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
    );
  }

  /// Builds Flutter assets/kernel with `flutter build bundle`.
  ///
  /// The output directory (default `build/flutter_assets`) is what other
  /// Flutter runtimes consume.
  factory DartBuildTarget.flutterBundle({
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
  }) => FlutterBundleBuildTarget(
    entryPoint: entryPoint,
    outputPath: outputPath,
    mode: mode,
    buildName: buildName,
    buildNumber: buildNumber,
    dartDefines: normalizeDartDefines(dartDefines),
    dartDefineFiles: dartDefineFiles,
    depfile: depfile,
    targetPlatform: targetPlatform,
    trackWidgetCreation: trackWidgetCreation,
    arguments: arguments,
  );

  /// Entry point passed to the toolchain, or `null` for `dart build cli`
  /// when the single `bin/` file should be inferred.
  String? get entryPoint;

  /// Output file (compile targets) or directory (`dart build cli`,
  /// Flutter targets), relative to the working directory unless absolute.
  String get outputPath;

  /// Whether [outputPath] is a directory tree rather than a single file.
  bool get isDirectoryOutput;

  /// Environment defines (`-Dkey=value` / `--dart-define=key=value`).
  Map<String, pulumi.Input<String>> get defines;

  /// Web-only defines (`--web-define`); empty except for Flutter web.
  Map<String, pulumi.Input<String>> get webDefines =>
      const <String, pulumi.Input<String>>{};
}

/// `dart compile exe` target.
final class DartExecutableBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  final DartBuildOs? targetOs;
  final DartBuildArch? targetArch;
  final String? targetSanitizer;
  @override
  final Map<String, pulumi.Input<String>> defines;
  final bool enableAsserts;
  final String? packages;
  final String? saveDebuggingInfo;
  final String? depfile;
  final DartVerbosity? verbosity;
  final List<String> arguments;

  DartExecutableBuildTarget({
    required this.entryPoint,
    this.outputPath = 'build_deploy/bin/server',
    this.targetOs = DartBuildOs.linux,
    this.targetArch = DartBuildArch.x64,
    this.targetSanitizer,
    Map<String, Object?> defines = const {},
    this.enableAsserts = false,
    this.packages,
    this.saveDebuggingInfo,
    this.depfile,
    this.verbosity,
    this.arguments = const [],
  }) : defines = normalizeDartDefines(defines) {
    _validateOutputPath(outputPath, 'outputPath');
    if (targetSanitizer != null && targetSanitizer != 'none') {
      throw ArgumentError.value(
        targetSanitizer,
        'targetSanitizer',
        'Only "none" is supported',
      );
    }
  }

  @override
  bool get isDirectoryOutput => false;
}

/// `dart compile aot-snapshot` target.
final class DartAotSnapshotBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  final DartBuildOs? targetOs;
  final DartBuildArch? targetArch;
  final String? targetSanitizer;
  @override
  final Map<String, pulumi.Input<String>> defines;
  final bool enableAsserts;
  final String? packages;
  final String? saveDebuggingInfo;
  final String? depfile;
  final DartVerbosity? verbosity;
  final List<String> arguments;

  DartAotSnapshotBuildTarget({
    required this.entryPoint,
    this.outputPath = 'build_deploy/bin/app.aot',
    this.targetOs = DartBuildOs.linux,
    this.targetArch = DartBuildArch.x64,
    this.targetSanitizer,
    Map<String, Object?> defines = const {},
    this.enableAsserts = false,
    this.packages,
    this.saveDebuggingInfo,
    this.depfile,
    this.verbosity,
    this.arguments = const [],
  }) : defines = normalizeDartDefines(defines) {
    _validateOutputPath(outputPath, 'outputPath');
    if (targetSanitizer != null && targetSanitizer != 'none') {
      throw ArgumentError.value(
        targetSanitizer,
        'targetSanitizer',
        'Only "none" is supported',
      );
    }
  }

  @override
  bool get isDirectoryOutput => false;
}

/// `dart compile jit-snapshot` target.
final class DartJitSnapshotBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  @override
  final Map<String, pulumi.Input<String>> defines;
  final bool enableAsserts;
  final String? packages;
  final String? depfile;
  final DartVerbosity? verbosity;
  final List<String> trainingArguments;
  final List<String> arguments;

  DartJitSnapshotBuildTarget({
    required this.entryPoint,
    this.outputPath = 'build_deploy/bin/app.jit',
    Map<String, Object?> defines = const {},
    this.enableAsserts = false,
    this.packages,
    this.depfile,
    this.verbosity,
    this.trainingArguments = const [],
    this.arguments = const [],
  }) : defines = normalizeDartDefines(defines) {
    _validateOutputPath(outputPath, 'outputPath');
  }

  @override
  bool get isDirectoryOutput => false;
}

/// `dart compile kernel` target.
final class DartKernelBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  @override
  final Map<String, pulumi.Input<String>> defines;
  final bool? linkPlatform;
  final bool? embedSources;
  final String? packages;
  final String? depfile;
  final DartVerbosity? verbosity;
  final List<String> arguments;

  DartKernelBuildTarget({
    required this.entryPoint,
    this.outputPath = 'build_deploy/bin/app.dill',
    Map<String, Object?> defines = const {},
    this.linkPlatform,
    this.embedSources,
    this.packages,
    this.depfile,
    this.verbosity,
    this.arguments = const [],
  }) : defines = normalizeDartDefines(defines) {
    _validateOutputPath(outputPath, 'outputPath');
  }

  @override
  bool get isDirectoryOutput => false;
}

/// `dart compile js` target.
final class DartJavascriptBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  final int optimizationLevel;
  final bool minify;
  final bool csp;
  final bool sourceMaps;
  final bool enableAsserts;
  @override
  final Map<String, pulumi.Input<String>> defines;
  final String? packages;
  final List<String> arguments;

  DartJavascriptBuildTarget({
    required this.entryPoint,
    this.outputPath = 'build_deploy/web/main.js',
    this.optimizationLevel = 2,
    this.minify = false,
    this.csp = false,
    this.sourceMaps = true,
    this.enableAsserts = false,
    Map<String, Object?> defines = const {},
    this.packages,
    this.arguments = const [],
  }) : defines = normalizeDartDefines(defines) {
    _validateOutputPath(outputPath, 'outputPath');
  }

  @override
  bool get isDirectoryOutput => false;
}

/// `dart compile wasm` target.
final class DartWebAssemblyBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  final bool sourceMaps;
  final bool enableAsserts;
  final bool verbose;
  @override
  final Map<String, pulumi.Input<String>> defines;
  final String? depfile;
  final List<String> arguments;

  DartWebAssemblyBuildTarget({
    required this.entryPoint,
    this.outputPath = 'build_deploy/web/main.wasm',
    this.sourceMaps = true,
    this.enableAsserts = false,
    this.verbose = false,
    Map<String, Object?> defines = const {},
    this.depfile,
    this.arguments = const [],
  }) : defines = normalizeDartDefines(defines) {
    _validateOutputPath(outputPath, 'outputPath');
  }

  @override
  bool get isDirectoryOutput => false;
}

/// `dart build cli` target.
final class DartCliBuildTarget extends DartBuildTarget {
  @override
  final String? entryPoint;
  final String outputDirectory;
  final bool enableAsserts;
  final String? packages;
  final String? depfile;
  final DartVerbosity? verbosity;
  final String? targetSanitizer;
  final DartBuildOs? targetOs;
  final DartBuildArch? targetArch;
  final String? rootPackage;
  final List<String> arguments;

  DartCliBuildTarget({
    this.entryPoint,
    this.outputDirectory = 'build_deploy',
    this.enableAsserts = false,
    this.packages,
    this.depfile,
    this.verbosity,
    this.targetSanitizer,
    this.targetOs,
    this.targetArch,
    this.rootPackage,
    this.arguments = const [],
  }) {
    _validateOutputPath(outputDirectory, 'outputDirectory');
  }

  @override
  String get outputPath => outputDirectory;

  @override
  bool get isDirectoryOutput => true;

  @override
  Map<String, pulumi.Input<String>> get defines =>
      const <String, pulumi.Input<String>>{};
}

/// `flutter build web` target.
final class FlutterWebBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  final FlutterBuildMode mode;
  final String? buildName;
  final String? buildNumber;
  final Map<String, pulumi.Input<String>> dartDefines;
  final List<String> dartDefineFiles;
  @override
  final Map<String, pulumi.Input<String>> webDefines;
  final List<String> webDefineFiles;
  final String? baseHref;
  final String? staticAssetsUrl;
  final bool? webResourcesCdn;
  final int? optimizationLevel;
  final bool? sourceMaps;
  final bool csp;
  final bool? nativeNullAssertions;
  final bool? treeShakeIcons;
  final bool wasm;
  final bool? stripWasm;
  final bool? wasmDryRun;
  final List<String> arguments;

  FlutterWebBuildTarget({
    this.entryPoint = 'lib/main.dart',
    this.outputPath = 'build/web',
    this.mode = FlutterBuildMode.release,
    this.buildName,
    this.buildNumber,
    this.dartDefines = const <String, pulumi.Input<String>>{},
    this.dartDefineFiles = const [],
    this.webDefines = const <String, pulumi.Input<String>>{},
    this.webDefineFiles = const [],
    this.baseHref,
    this.staticAssetsUrl,
    this.webResourcesCdn,
    this.optimizationLevel,
    this.sourceMaps,
    this.csp = false,
    this.nativeNullAssertions,
    this.treeShakeIcons,
    this.wasm = false,
    this.stripWasm,
    this.wasmDryRun,
    this.arguments = const [],
  }) {
    _validateOutputPath(outputPath, 'outputPath');
  }

  @override
  Map<String, pulumi.Input<String>> get defines => dartDefines;

  @override
  bool get isDirectoryOutput => true;
}

/// `flutter build bundle` target.
final class FlutterBundleBuildTarget extends DartBuildTarget {
  @override
  final String entryPoint;
  @override
  final String outputPath;
  final FlutterBuildMode mode;
  final String? buildName;
  final String? buildNumber;
  final Map<String, pulumi.Input<String>> dartDefines;
  final List<String> dartDefineFiles;
  final String? depfile;
  final FlutterTargetPlatform? targetPlatform;
  final bool? trackWidgetCreation;
  final List<String> arguments;

  FlutterBundleBuildTarget({
    this.entryPoint = 'lib/main.dart',
    this.outputPath = 'build/flutter_assets',
    this.mode = FlutterBuildMode.debug,
    this.buildName,
    this.buildNumber,
    this.dartDefines = const <String, pulumi.Input<String>>{},
    this.dartDefineFiles = const [],
    this.depfile,
    this.targetPlatform,
    this.trackWidgetCreation,
    this.arguments = const [],
  }) {
    _validateOutputPath(outputPath, 'outputPath');
  }

  @override
  Map<String, pulumi.Input<String>> get defines => dartDefines;

  @override
  bool get isDirectoryOutput => true;
}

/// Parent directory of [path] in `/`-separated form, or `.`.
String dartBuildDirectoryName(String path) {
  final separator = path.lastIndexOf('/');
  return separator < 0 ? '.' : path.substring(0, separator);
}

/// Default archive path for [target] when none is configured.
///
/// File targets archive beside their staging directory
/// (`build_deploy/bin/server` → `build_deploy.tar.gz`, containing
/// `bin/server`); directory targets archive beside the directory
/// (`build/web` → `build/web.tar.gz`, containing the web app at its root).
String defaultDartBuildArchivePath(DartBuildTarget target) {
  if (target.isDirectoryOutput) {
    return '${target.outputPath}.tar.gz';
  }
  final staging = dartBuildDirectoryName(
    dartBuildDirectoryName(target.outputPath),
  );
  if (staging == '.' || staging.isEmpty) {
    final directory = dartBuildDirectoryName(target.outputPath);
    return directory == '.'
        ? '${target.outputPath}.tar.gz'
        : '$directory.tar.gz';
  }
  return '$staging.tar.gz';
}

/// Returns [target] with [defines] (and Flutter-web [webDefines]) merged
/// over its own defines. Used by the fluent builder so builder-level
/// defines work regardless of when they were set.
///
/// Throws [ArgumentError] for `dart build cli` (which has no `-D` flag)
/// and for web defines on non-Flutter-web targets.
DartBuildTarget withDartDefines(
  DartBuildTarget target,
  Map<String, Object?> defines, {
  Map<String, Object?> webDefines = const {},
}) {
  if (defines.isEmpty && webDefines.isEmpty) return target;
  if (webDefines.isNotEmpty && target is! FlutterWebBuildTarget) {
    throw ArgumentError(
      'webDefines only apply to flutterWeb targets; got ${target.runtimeType}',
    );
  }
  final merged = <String, Object?>{...target.defines, ...defines};
  return switch (target) {
    DartExecutableBuildTarget t => DartExecutableBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      targetOs: t.targetOs,
      targetArch: t.targetArch,
      targetSanitizer: t.targetSanitizer,
      defines: merged,
      enableAsserts: t.enableAsserts,
      packages: t.packages,
      saveDebuggingInfo: t.saveDebuggingInfo,
      depfile: t.depfile,
      verbosity: t.verbosity,
      arguments: t.arguments,
    ),
    DartAotSnapshotBuildTarget t => DartAotSnapshotBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      targetOs: t.targetOs,
      targetArch: t.targetArch,
      targetSanitizer: t.targetSanitizer,
      defines: merged,
      enableAsserts: t.enableAsserts,
      packages: t.packages,
      saveDebuggingInfo: t.saveDebuggingInfo,
      depfile: t.depfile,
      verbosity: t.verbosity,
      arguments: t.arguments,
    ),
    DartJitSnapshotBuildTarget t => DartJitSnapshotBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      defines: merged,
      enableAsserts: t.enableAsserts,
      packages: t.packages,
      depfile: t.depfile,
      verbosity: t.verbosity,
      trainingArguments: t.trainingArguments,
      arguments: t.arguments,
    ),
    DartKernelBuildTarget t => DartKernelBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      defines: merged,
      linkPlatform: t.linkPlatform,
      embedSources: t.embedSources,
      packages: t.packages,
      depfile: t.depfile,
      verbosity: t.verbosity,
      arguments: t.arguments,
    ),
    DartJavascriptBuildTarget t => DartJavascriptBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      optimizationLevel: t.optimizationLevel,
      minify: t.minify,
      csp: t.csp,
      sourceMaps: t.sourceMaps,
      enableAsserts: t.enableAsserts,
      defines: merged,
      packages: t.packages,
      arguments: t.arguments,
    ),
    DartWebAssemblyBuildTarget t => DartWebAssemblyBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      sourceMaps: t.sourceMaps,
      enableAsserts: t.enableAsserts,
      verbose: t.verbose,
      defines: merged,
      depfile: t.depfile,
      arguments: t.arguments,
    ),
    DartCliBuildTarget() => throw ArgumentError(
      'dart build cli targets do not accept defines; '
      'pass them via additionalArguments instead',
    ),
    FlutterWebBuildTarget t => FlutterWebBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      mode: t.mode,
      buildName: t.buildName,
      buildNumber: t.buildNumber,
      dartDefines: normalizeDartDefines(merged),
      dartDefineFiles: t.dartDefineFiles,
      webDefines: normalizeDartDefines({...t.webDefines, ...webDefines}),
      webDefineFiles: t.webDefineFiles,
      baseHref: t.baseHref,
      staticAssetsUrl: t.staticAssetsUrl,
      webResourcesCdn: t.webResourcesCdn,
      optimizationLevel: t.optimizationLevel,
      sourceMaps: t.sourceMaps,
      csp: t.csp,
      nativeNullAssertions: t.nativeNullAssertions,
      treeShakeIcons: t.treeShakeIcons,
      wasm: t.wasm,
      stripWasm: t.stripWasm,
      wasmDryRun: t.wasmDryRun,
      arguments: t.arguments,
    ),
    FlutterBundleBuildTarget t => FlutterBundleBuildTarget(
      entryPoint: t.entryPoint,
      outputPath: t.outputPath,
      mode: t.mode,
      buildName: t.buildName,
      buildNumber: t.buildNumber,
      dartDefines: normalizeDartDefines(merged),
      dartDefineFiles: t.dartDefineFiles,
      depfile: t.depfile,
      targetPlatform: t.targetPlatform,
      trackWidgetCreation: t.trackWidgetCreation,
      arguments: t.arguments,
    ),
  };
}
