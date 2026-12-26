import 'dart:io';

import 'package:crypto/crypto.dart';

/// Directory names excluded from the source digest, wherever they appear.
const dartBuildIgnoredDirectories = <String>{
  '.dart_tool',
  '.git',
  '.pub-cache',
  'build',
};

/// Generated file names excluded from the source digest, wherever they appear.
const dartBuildIgnoredFiles = <String>{
  '.flutter-plugins',
  '.flutter-plugins-dependencies',
};

/// Hashes every build input under [workingDirectory].
///
/// All files are included except ignored directories
/// ([dartBuildIgnoredDirectories]), ignored generated files
/// ([dartBuildIgnoredFiles]), and [ignoredPaths] — paths relative to
/// [workingDirectory] naming the build output and archive, which must never
/// feed back into the digest. This intentionally covers non-Dart inputs:
/// Flutter assets, `web/`, fonts, `hook/` sources, define files, and
/// manifests (`pubspec.yaml`/`pubspec.lock`/`build.yaml`).
///
/// A missing [workingDirectory] hashes to a stable placeholder so creating
/// the directory later still changes the digest.
String dartBuildSourceDigest(
  String workingDirectory, {
  Iterable<String> ignoredPaths = const [],
}) {
  final root = Directory(workingDirectory).absolute;
  final output = <int>[];
  if (!root.existsSync()) {
    output.addAll('missing:${root.path}'.codeUnits);
    return sha256.convert(output).toString();
  }

  final ignored = ignoredPaths
      .map(_normalizeRelativePath)
      .where((path) => path.isNotEmpty)
      .toSet();

  final files =
      root
          .listSync(recursive: true, followLinks: false)
          .whereType<File>()
          .where((file) => _isBuildInput(root, file, ignored))
          .toList()
        ..sort((left, right) => left.path.compareTo(right.path));

  for (final file in files) {
    output
      ..addAll(file.path.substring(root.path.length).codeUnits)
      ..add(0)
      ..addAll(file.readAsBytesSync())
      ..add(0);
  }
  return sha256.convert(output).toString();
}

bool _isBuildInput(Directory root, File file, Set<String> ignoredPaths) {
  final relative = file.path.substring(root.path.length + 1);
  final segments = relative.split(Platform.pathSeparator);
  if (segments.any(dartBuildIgnoredDirectories.contains)) return false;
  if (dartBuildIgnoredFiles.contains(segments.last)) return false;
  final normalized = segments.join('/');
  if (ignoredPaths.contains(normalized)) return false;
  return !ignoredPaths.any((ignored) => normalized.startsWith('$ignored/'));
}

String _normalizeRelativePath(String path) {
  var normalized = path.replaceAll('\\', '/');
  while (normalized.startsWith('./')) {
    normalized = normalized.substring(2);
  }
  while (normalized.endsWith('/')) {
    normalized = normalized.substring(0, normalized.length - 1);
  }
  if (Platform.pathSeparator != '/') {
    normalized = normalized.replaceAll('/', Platform.pathSeparator);
    // Re-join with '/' for comparison against segment-joined paths.
    return normalized.split(Platform.pathSeparator).join('/');
  }
  return normalized;
}
