import 'target.dart';

/// Renders the POSIX shell script that performs a [DartBuildTarget] build.
///
/// [resolvedDefines]/[resolvedWebDefines] are the already-resolved dart-define
/// values keyed as in the target; the DartBuild component resolves
/// `Input`/`Output` define values before calling this. [runPubGet] applies
/// to Dart targets only — Flutter targets take [pubFlag] (`--pub` /
/// `--no-pub`, or `null` for the CLI default).
///
/// When [archive] is true the script also writes a `.tar.gz` at
/// [archivePath] (default: `defaultDartBuildArchivePath(target)`) whose
/// contents are the output tree rooted at its own top level, e.g.
/// `bin/server` for an executable or `index.html` for Flutter web.
String renderDartBuildScript({
  required DartBuildTarget target,
  required String dartExecutable,
  String? flutterExecutable,
  Map<String, String> resolvedDefines = const {},
  Map<String, String> resolvedWebDefines = const {},
  bool runPubGet = false,
  bool runBuildRunner = false,
  List<String> buildRunnerArguments = const [],
  String? pubFlag,
  bool archive = true,
  String? archivePath,
  List<String> additionalArguments = const [],
  List<String> preCommands = const [],
  List<String> postCommands = const [],
}) {
  final lines = <String>['set -eu'];

  final flutterTarget =
      target is FlutterWebBuildTarget || target is FlutterBundleBuildTarget;
  if (runPubGet && !flutterTarget) {
    lines.add('${_quote(dartExecutable)} pub get');
  }
  lines.addAll(preCommands);

  if (runBuildRunner) {
    final runnerExecutable = flutterTarget ? flutterExecutable : dartExecutable;
    if (runnerExecutable == null) {
      throw StateError('A Flutter executable is required to run build_runner');
    }
    final prefix = flutterTarget
        ? '${_quote(runnerExecutable)} pub run build_runner build'
        : '${_quote(runnerExecutable)} run build_runner build';
    lines.add(
      '$prefix --delete-conflicting-outputs${_arguments(buildRunnerArguments)}',
    );
  }

  final effectiveArchivePath = archive
      ? archivePath ?? defaultDartBuildArchivePath(target)
      : null;

  lines.addAll(
    _cleanLines(target, archivePath: effectiveArchivePath, archive: archive),
  );

  lines.add(
    _buildCommand(
      target: target,
      dartExecutable: dartExecutable,
      flutterExecutable: flutterExecutable,
      resolvedDefines: resolvedDefines,
      resolvedWebDefines: resolvedWebDefines,
      pubFlag: pubFlag,
      additionalArguments: additionalArguments,
    ),
  );
  lines.addAll(postCommands);

  if (archive) {
    lines.add(_tarLine(target, effectiveArchivePath!));
  }

  return '${lines.join('\n')}\n';
}

/// Renders the `rm` command used when `cleanOnDelete` is enabled.
String renderDartBuildCleanCommand(
  DartBuildTarget target, {
  String? archivePath,
}) {
  final paths = <String>[target.outputPath, ?archivePath];
  return 'rm -rf ${paths.map(_quote).join(' ')}';
}

List<String> _cleanLines(
  DartBuildTarget target, {
  required String? archivePath,
  required bool archive,
}) {
  final archiveArg = archive && archivePath != null
      ? ' ${_quote(archivePath)}'
      : '';
  if (target.isDirectoryOutput) {
    final lines = ['rm -rf ${_quote(target.outputPath)}$archiveArg'];
    if (target is DartCliBuildTarget) {
      lines.add('mkdir -p ${_quote(target.outputPath)}');
    }
    return lines;
  }
  final outputDirectory = dartBuildDirectoryName(target.outputPath);
  final staging = dartBuildDirectoryName(outputDirectory);
  if (staging == '.' || staging.isEmpty) {
    return [
      'rm -f ${_quote(target.outputPath)}$archiveArg',
      'mkdir -p ${_quote(outputDirectory)}',
    ];
  }
  return [
    'rm -rf ${_quote(staging)}$archiveArg',
    'mkdir -p ${_quote(outputDirectory)}',
  ];
}

String _tarLine(DartBuildTarget target, String archivePath) {
  if (target.isDirectoryOutput) {
    return 'tar -czf ${_quote(archivePath)} -C ${_quote(target.outputPath)} .';
  }
  final outputDirectory = dartBuildDirectoryName(target.outputPath);
  final staging = dartBuildDirectoryName(outputDirectory);
  if (staging == '.' || staging.isEmpty) {
    final base = target.outputPath.split('/').last;
    return 'tar -czf ${_quote(archivePath)} -C ${_quote(outputDirectory)} ${_quote(base)}';
  }
  return 'tar -czf ${_quote(archivePath)} -C ${_quote(staging)} .';
}

String _buildCommand({
  required DartBuildTarget target,
  required String dartExecutable,
  required String? flutterExecutable,
  required Map<String, String> resolvedDefines,
  required Map<String, String> resolvedWebDefines,
  required String? pubFlag,
  required List<String> additionalArguments,
}) {
  final extra = _arguments(additionalArguments);
  final dartDefines = _dartDefines(resolvedDefines);

  return switch (target) {
    DartExecutableBuildTarget t =>
      '${_quote(dartExecutable)} compile exe'
          '${_targetOsArch(t.targetOs, t.targetArch, t.targetSanitizer)}'
          '$dartDefines'
          '${t.enableAsserts ? ' --enable-asserts' : ''}'
          '${_flagValue('--packages', t.packages)}'
          '${_flagValue('--save-debugging-info', t.saveDebuggingInfo)}'
          '${_flagValue('--depfile', t.depfile)}'
          '${_verbosity(t.verbosity)}'
          '$extra -o ${_quote(t.outputPath)} ${_quote(t.entryPoint)}',
    DartAotSnapshotBuildTarget t =>
      '${_quote(dartExecutable)} compile aot-snapshot'
          '${_targetOsArch(t.targetOs, t.targetArch, t.targetSanitizer)}'
          '$dartDefines'
          '${t.enableAsserts ? ' --enable-asserts' : ''}'
          '${_flagValue('--packages', t.packages)}'
          '${_flagValue('--save-debugging-info', t.saveDebuggingInfo)}'
          '${_flagValue('--depfile', t.depfile)}'
          '${_verbosity(t.verbosity)}'
          '$extra -o ${_quote(t.outputPath)} ${_quote(t.entryPoint)}',
    DartJitSnapshotBuildTarget t =>
      '${_quote(dartExecutable)} compile jit-snapshot'
          '$dartDefines'
          '${t.enableAsserts ? ' --enable-asserts' : ''}'
          '${_flagValue('--packages', t.packages)}'
          '${_flagValue('--depfile', t.depfile)}'
          '${_verbosity(t.verbosity)}'
          '$extra -o ${_quote(t.outputPath)} ${_quote(t.entryPoint)}'
          '${_arguments(t.trainingArguments)}',
    DartKernelBuildTarget t =>
      '${_quote(dartExecutable)} compile kernel'
          '$dartDefines'
          '${_negatableFlag('--link-platform', t.linkPlatform)}'
          '${_negatableFlag('--embed-sources', t.embedSources)}'
          '${_flagValue('--packages', t.packages)}'
          '${_flagValue('--depfile', t.depfile)}'
          '${_verbosity(t.verbosity)}'
          '$extra -o ${_quote(t.outputPath)} ${_quote(t.entryPoint)}',
    DartJavascriptBuildTarget t =>
      '${_quote(dartExecutable)} compile js ${_quote('-O${t.optimizationLevel}')}'
          '${t.minify ? ' -m' : ''}'
          '${t.csp ? ' --csp' : ''}'
          '${t.sourceMaps ? '' : ' --no-source-maps'}'
          '${t.enableAsserts ? ' --enable-asserts' : ''}'
          '$dartDefines'
          '${_flagValue('--packages', t.packages)}'
          '$extra -o ${_quote(t.outputPath)} ${_quote(t.entryPoint)}',
    DartWebAssemblyBuildTarget t =>
      '${_quote(dartExecutable)} compile wasm'
          '${t.sourceMaps ? ' --source-maps' : ' --no-source-maps'}'
          '${t.enableAsserts ? ' --enable-asserts' : ''}'
          '${t.verbose ? ' -v' : ''}'
          '$dartDefines'
          '${_flagValue('--depfile', t.depfile)}'
          '$extra -o ${_quote(t.outputPath)} ${_quote(t.entryPoint)}',
    DartCliBuildTarget t =>
      '${_quote(dartExecutable)} build cli'
          '${t.entryPoint == null ? '' : ' --target=${_quote(t.entryPoint!)}'}'
          ' --output=${_quote(t.outputDirectory)}'
          '${_flagValue('--packages', t.packages)}'
          '${t.enableAsserts ? ' --enable-asserts' : ''}'
          '${_verbosity(t.verbosity)}'
          '${_flagValue('--depfile', t.depfile)}'
          '${_flagValue('--target-sanitizer', t.targetSanitizer)}'
          '${t.targetOs == null ? '' : ' --target-os=${_quote(t.targetOs!.name)}'}'
          '${t.targetArch == null ? '' : ' --target-arch=${_quote(t.targetArch!.name)}'}'
          '${_flagValue('--root-package', t.rootPackage)}'
          '$extra',
    FlutterWebBuildTarget t => _flutterWebCommand(
      t,
      flutterExecutable,
      resolvedDefines,
      resolvedWebDefines,
      pubFlag,
      extra,
    ),
    FlutterBundleBuildTarget t => _flutterBundleCommand(
      t,
      flutterExecutable,
      resolvedDefines,
      pubFlag,
      extra,
    ),
  };
}

String _flutterWebCommand(
  FlutterWebBuildTarget t,
  String? flutterExecutable,
  Map<String, String> resolvedDefines,
  Map<String, String> resolvedWebDefines,
  String? pubFlag,
  String extraArguments,
) {
  if (flutterExecutable == null) {
    throw StateError('A Flutter executable is required for flutterWeb targets');
  }
  return '${_quote(flutterExecutable)} build web --${t.mode.name}'
      ' --target=${_quote(t.entryPoint)}'
      ' --output=${_quote(t.outputPath)}'
      '${pubFlag == null ? '' : ' $pubFlag'}'
      '${_flagValue('--build-name', t.buildName)}'
      '${_flagValue('--build-number', t.buildNumber)}'
      '${_flutterDefines('--dart-define', resolvedDefines)}'
      '${_flagFiles('--dart-define-from-file', t.dartDefineFiles)}'
      '${_flutterDefines('--web-define', resolvedWebDefines)}'
      '${_flagFiles('--web-define-from-file', t.webDefineFiles)}'
      '${_flagValue('--base-href', t.baseHref)}'
      '${_flagValue('--static-assets-url', t.staticAssetsUrl)}'
      '${_negatableFlag('--web-resources-cdn', t.webResourcesCdn)}'
      '${t.optimizationLevel == null ? '' : ' --optimization-level=${t.optimizationLevel}'}'
      '${_negatableFlag('--source-maps', t.sourceMaps)}'
      '${t.csp ? ' --csp' : ''}'
      '${_negatableFlag('--native-null-assertions', t.nativeNullAssertions)}'
      '${_negatableFlag('--tree-shake-icons', t.treeShakeIcons)}'
      '${t.wasm ? ' --wasm' : ''}'
      '${_negatableFlag('--strip-wasm', t.stripWasm)}'
      '${_negatableFlag('--wasm-dry-run', t.wasmDryRun)}'
      '$extraArguments';
}

String _flutterBundleCommand(
  FlutterBundleBuildTarget t,
  String? flutterExecutable,
  Map<String, String> resolvedDefines,
  String? pubFlag,
  String extraArguments,
) {
  if (flutterExecutable == null) {
    throw StateError(
      'A Flutter executable is required for flutterBundle targets',
    );
  }
  return '${_quote(flutterExecutable)} build bundle --${t.mode.name}'
      ' --target=${_quote(t.entryPoint)}'
      ' --asset-dir=${_quote(t.outputPath)}'
      '${pubFlag == null ? '' : ' $pubFlag'}'
      '${_flagValue('--build-name', t.buildName)}'
      '${_flagValue('--build-number', t.buildNumber)}'
      '${_flutterDefines('--dart-define', resolvedDefines)}'
      '${_flagFiles('--dart-define-from-file', t.dartDefineFiles)}'
      '${_flagValue('--depfile', t.depfile)}'
      '${t.targetPlatform == null ? '' : ' --target-platform=${_quote(t.targetPlatform!.command)}'}'
      '${_negatableFlag('--track-widget-creation', t.trackWidgetCreation)}'
      '$extraArguments';
}

String _quote(String value) => "'${value.replaceAll("'", "'\"'\"'")}'";

String _arguments(List<String> values) =>
    values.isEmpty ? '' : ' ${values.map(_quote).join(' ')}';

String _flagValue(String flag, String? value) =>
    value == null ? '' : ' $flag=${_quote(value)}';

String _flagFiles(String flag, List<String> files) =>
    files.isEmpty ? '' : files.map((f) => ' $flag=${_quote(f)}').join();

String _verbosity(DartVerbosity? verbosity) =>
    verbosity == null ? '' : ' --verbosity=${_quote(verbosity.name)}';

String _targetOsArch(DartBuildOs? os, DartBuildArch? arch, String? sanitizer) =>
    '${os == null ? '' : ' --target-os=${_quote(os.name)}'}'
    '${arch == null ? '' : ' --target-arch=${_quote(arch.name)}'}'
    '${sanitizer == null ? '' : ' --target-sanitizer=${_quote(sanitizer)}'}';

String _negatableFlag(String flag, bool? value) {
  if (value == null) return '';
  return value ? ' $flag' : ' --no-${flag.substring(2)}';
}

String _dartDefines(Map<String, String> defines) {
  if (defines.isEmpty) return '';
  return defines.entries
      .map((e) => ' ${_quote('-D${e.key}=${e.value}')}')
      .join();
}

String _flutterDefines(String flag, Map<String, String> defines) {
  if (defines.isEmpty) return '';
  return defines.entries
      .map((e) => ' $flag=${_quote('${e.key}=${e.value}')}')
      .join();
}
