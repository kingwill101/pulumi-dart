import 'dart:io';

/// Resolves the Dart SDK executable.
///
/// Order: explicit [configured]; a `dart` sibling of [flutterExecutable]
/// (same `bin/` directory, or the bundled
/// `bin/cache/dart-sdk/bin/dart` of a Flutter SDK); the currently running
/// executable when it is Dart; finally `dart` on `PATH`.
String resolveDartExecutable(
  String? configured, {
  String? flutterExecutable,
  String? currentExecutable,
  Map<String, String>? environment,
}) {
  if (configured case final configured? when configured.trim().isNotEmpty) {
    return configured;
  }

  if (flutterExecutable != null && flutterExecutable.trim().isNotEmpty) {
    for (final candidate in _dartSiblingsOfFlutter(flutterExecutable)) {
      if (File(candidate).existsSync()) return candidate;
    }
  }

  final current = currentExecutable ?? Platform.resolvedExecutable;
  if (_isDartExecutable(current)) return current;

  final onPath = _findOnPath(
    Platform.isWindows ? const ['dart.exe', 'dart.bat'] : const ['dart'],
    environment,
  );
  if (onPath != null) return onPath;

  throw StateError(
    'Unable to find the Dart SDK executable. Set '
    'DartBuildArgs.dartExecutable or add dart to PATH.',
  );
}

/// Resolves the Flutter SDK executable.
///
/// Order: explicit [configured]; the currently running executable when it
/// is Flutter; a `flutter` sibling of [dartExecutable] (or of the resolved
/// Dart executable); an FVM SDK for [workingDirectory]
/// (`.fvm/flutter_sdk`, or the version pinned in `.fvmrc` under
/// `$FVM_HOME`/`~/fvm`); finally `flutter` on `PATH`.
String resolveFlutterExecutable(
  String? configured, {
  String? dartExecutable,
  String? currentExecutable,
  Map<String, String>? environment,
  String? workingDirectory,
}) {
  if (configured case final configured? when configured.trim().isNotEmpty) {
    return configured;
  }

  final current = currentExecutable ?? Platform.resolvedExecutable;
  if (_isFlutterExecutable(current)) return current;

  String? dart;
  if (dartExecutable != null && dartExecutable.trim().isNotEmpty) {
    dart = dartExecutable;
  } else {
    try {
      dart = resolveDartExecutable(
        null,
        currentExecutable: current,
        environment: environment,
      );
    } on StateError {
      dart = null;
    }
  }
  if (dart != null) {
    for (final candidate in _flutterSiblingsOfDart(dart)) {
      if (File(candidate).existsSync()) return candidate;
    }
  }

  final fvm = _findFvmFlutterExecutable(workingDirectory, environment);
  if (fvm != null) return fvm;

  final onPath = _findOnPath(
    Platform.isWindows
        ? const ['flutter.bat', 'flutter.exe', 'flutter']
        : const ['flutter'],
    environment,
  );
  if (onPath != null) return onPath;

  throw StateError(
    'Unable to find the Flutter SDK executable. Set '
    'DartBuildArgs.flutterExecutable or add flutter to PATH.',
  );
}

List<String> _dartSiblingsOfFlutter(String flutterPath) {
  final flutterName = Platform.isWindows ? 'dart.bat' : 'dart';
  final directory = File(flutterPath).parent.path;
  return [
    _join(directory, flutterName),
    _join(directory, 'cache', 'dart-sdk', 'bin', flutterName),
  ];
}

List<String> _flutterSiblingsOfDart(String dartPath) {
  final flutterNames = Platform.isWindows
      ? const ['flutter.bat', 'flutter.exe']
      : const ['flutter'];
  final directory = File(dartPath).parent.path;
  // <flutter>/bin/cache/dart-sdk/bin/dart -> <flutter>/bin/flutter
  final flutterRootBin = File(dartPath)
      .parent // dart-sdk/bin
      .parent // dart-sdk
      .parent // cache
      .parent // bin
      .path;
  return [
    for (final name in flutterNames) _join(directory, name),
    for (final name in flutterNames) _join(flutterRootBin, name),
  ];
}

String? _findFvmFlutterExecutable(
  String? workingDirectory,
  Map<String, String>? environment,
) {
  if (workingDirectory == null) return null;
  final executableName = Platform.isWindows ? 'flutter.bat' : 'flutter';
  var directory = Directory(workingDirectory).absolute;
  while (true) {
    final linked = File(
      _join(directory.path, '.fvm', 'flutter_sdk', 'bin', executableName),
    );
    if (linked.existsSync()) return linked.absolute.path;

    final pinned = File(_join(directory.path, '.fvmrc'));
    if (pinned.existsSync()) {
      final version = _fvmPinnedVersion(pinned);
      if (version != null) {
        final env = environment ?? Platform.environment;
        final homes = <String>[
          ?env['FVM_HOME'],
          if (env['HOME'] case final home?) _join(home, 'fvm'),
        ];
        for (final home in homes) {
          final candidate = File(
            _join(home, 'versions', version, 'bin', executableName),
          );
          if (candidate.existsSync()) return candidate.absolute.path;
        }
      }
    }

    final parent = directory.parent;
    if (parent.path == directory.path) return null;
    directory = parent;
  }
}

String? _fvmPinnedVersion(File config) {
  try {
    final text = config.readAsStringSync();
    final match = RegExp(r'"flutter"\s*:\s*"([^"]+)"').firstMatch(text);
    return match?.group(1);
  } on FileSystemException {
    return null;
  }
}

String? _findOnPath(List<String> names, Map<String, String>? environment) {
  final path = (environment ?? Platform.environment)['PATH'];
  if (path == null) return null;
  for (final entry in path.split(Platform.isWindows ? ';' : ':')) {
    if (entry.isEmpty) continue;
    for (final name in names) {
      final candidate = File(_join(entry, name));
      if (candidate.existsSync()) return candidate.absolute.path;
    }
  }
  return null;
}

String _join(
  String first,
  String second, [
  String? third,
  String? fourth,
  String? fifth,
]) {
  var result = first.endsWith(Platform.pathSeparator)
      ? first
      : '$first${Platform.pathSeparator}';
  result = '$result$second';
  for (final part in <String?>[third, fourth, fifth].nonNulls) {
    result = '$result${Platform.pathSeparator}$part';
  }
  return result;
}

bool _isDartExecutable(String path) {
  final name = path.split(Platform.pathSeparator).last.toLowerCase();
  return name == 'dart' || name == 'dart.exe' || name == 'dart.bat';
}

bool _isFlutterExecutable(String path) {
  final name = path.split(Platform.pathSeparator).last.toLowerCase();
  return name == 'flutter' || name == 'flutter.bat' || name == 'flutter.exe';
}
