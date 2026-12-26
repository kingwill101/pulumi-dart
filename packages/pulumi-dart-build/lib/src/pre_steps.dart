import 'dart:convert';
import 'dart:io';

import 'args.dart';

/// Whether the `build_runner build` pre-step should run for a project.
///
/// [DartBuildRunnerMode.auto] checks the package's own `pubspec.yaml`
/// (a `build_runner` dependency) and its own `.dart_tool/package_config.json`.
/// It deliberately does not walk up to a pub workspace root config: in a
/// workspace that merged config lists every member's dependencies, so
/// `build_runner` appearing there does not mean this package uses it.
bool shouldRunBuildRunner(
  DartBuildRunnerMode mode, {
  required String workingDirectory,
}) => switch (mode) {
  DartBuildRunnerMode.always => true,
  DartBuildRunnerMode.never => false,
  DartBuildRunnerMode.auto => _packageConfigContainsBuildRunner(
    workingDirectory,
  ),
};

/// Whether the `pub get` pre-step should run for a Dart target.
///
/// [DartPubGetMode.auto] runs only when no package config is resolved.
bool shouldRunPubGet(DartPubGetMode mode, {required String workingDirectory}) =>
    switch (mode) {
      DartPubGetMode.always => true,
      DartPubGetMode.never => false,
      DartPubGetMode.auto => findPackageConfigPath(workingDirectory) == null,
    };

/// Maps a pub-get mode to the Flutter build flag, if any.
///
/// `auto` keeps Flutter's default (run `pub get`), so it maps to `null`.
String? flutterPubFlag(DartPubGetMode mode) => switch (mode) {
  DartPubGetMode.auto => null,
  DartPubGetMode.always => '--pub',
  DartPubGetMode.never => '--no-pub',
};

/// Finds `.dart_tool/package_config.json` at or above [workingDirectory],
/// or `null` when the project has not been pub-getted.
String? findPackageConfigPath(String workingDirectory) {
  var directory = Directory(workingDirectory).absolute;
  while (true) {
    final candidate = File(
      '${directory.path}${Platform.pathSeparator}.dart_tool'
      '${Platform.pathSeparator}package_config.json',
    );
    if (candidate.existsSync()) return candidate.path;
    final parent = directory.parent;
    if (parent.path == directory.path) return null;
    directory = parent;
  }
}

bool _packageConfigContainsBuildRunner(String workingDirectory) {
  if (_pubspecDependsOnBuildRunner(workingDirectory)) return true;
  // Own-directory fallback for non-workspace packages: only this
  // directory's package config counts (see shouldRunBuildRunner doc).
  final path =
      '${Directory(workingDirectory).absolute.path}'
      '${Platform.pathSeparator}.dart_tool'
      '${Platform.pathSeparator}package_config.json';
  if (!File(path).existsSync()) return false;
  try {
    final decoded = jsonDecode(File(path).readAsStringSync());
    if (decoded is! Map<String, dynamic>) return false;
    final packages = decoded['packages'];
    return packages is List &&
        packages.whereType<Map<String, dynamic>>().any(
          (package) => package['name'] == 'build_runner',
        );
  } on FormatException {
    return false;
  }
}

/// Minimal `pubspec.yaml` scan for a `build_runner` dependency.
///
/// Avoids a YAML dependency just for this heuristic: tracks top-level
/// `dependencies:`/`dev_dependencies:` sections and their direct entries.
bool _pubspecDependsOnBuildRunner(String workingDirectory) {
  final pubspec = File(
    '${Directory(workingDirectory).absolute.path}'
    '${Platform.pathSeparator}pubspec.yaml',
  );
  if (!pubspec.existsSync()) return false;
  try {
    var inDependencies = false;
    for (final line in pubspec.readAsLinesSync()) {
      if (line.trim().isEmpty || line.trimLeft().startsWith('#')) continue;
      final indent = line.length - line.trimLeft().length;
      if (indent == 0) {
        final key = line.split(':').first.trim();
        inDependencies = key == 'dependencies' || key == 'dev_dependencies';
        continue;
      }
      if (!inDependencies || indent != 2) continue;
      final name = line.trim().split(':').first.trim().replaceAll('"', '');
      if (name == 'build_runner') return true;
    }
    return false;
  } on FileSystemException {
    return false;
  }
}
