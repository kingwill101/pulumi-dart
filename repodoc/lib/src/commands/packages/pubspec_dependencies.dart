import 'dart:io';

import 'package:pub_semver/pub_semver.dart';

final _dependencyPattern = RegExp(
  r'^(\s+)([A-Za-z0-9_-]+):\s*([^#\s][^#]*?)(\s*(?:#.*)?)$',
);

Map<String, String> readPulumiProviderDependencyConstraints(File pubspec) {
  if (!pubspec.existsSync()) return const {};

  final constraints = <String, String>{};
  var inDependencies = false;
  for (final line in pubspec.readAsLinesSync()) {
    if (!line.startsWith(RegExp(r'\s'))) {
      inDependencies = line.trim() == 'dependencies:';
      continue;
    }
    if (!inDependencies) continue;

    final match = _dependencyPattern.firstMatch(line);
    final name = match?.group(2);
    if (name != null && name.startsWith('pulumi_')) {
      constraints[name] = match!.group(3)!.trim();
    }
  }
  return constraints;
}

String rewritePulumiProviderDependencyLine(
  String line, {
  required String packageName,
  required String localPackageVersion,
  required String targetPackageVersion,
  required String upstreamVersion,
}) {
  final match = _dependencyPattern.firstMatch(line);
  if (match == null || match.group(2) != packageName) return line;

  final rawValue = match.group(3)!.trim();
  if (rawValue.isEmpty) return line;

  final quote = _matchingQuote(rawValue);
  final value = quote.isEmpty
      ? rawValue
      : rawValue.substring(1, rawValue.length - 1);

  String? replacement;
  if (value == localPackageVersion) {
    replacement = targetPackageVersion;
  } else if (_constraintRejectsVersion(value, targetPackageVersion)) {
    replacement = '^$upstreamVersion';
  }
  if (replacement == null) return line;

  final prefix = '${match.group(1)}${match.group(2)}: ';
  return '$prefix$quote$replacement$quote${match.group(4) ?? ''}';
}

bool pubspecDependsOnProviderUpdate(
  File pubspec, {
  required String packageName,
  required String localPackageVersion,
  required String targetPackageVersion,
  required String upstreamVersion,
}) {
  if (!pubspec.existsSync()) return false;
  for (final line in pubspec.readAsLinesSync()) {
    final rewritten = rewritePulumiProviderDependencyLine(
      line,
      packageName: packageName,
      localPackageVersion: localPackageVersion,
      targetPackageVersion: targetPackageVersion,
      upstreamVersion: upstreamVersion,
    );
    if (rewritten != line) return true;
  }
  return false;
}

String _matchingQuote(String value) {
  if (value.length < 2) return '';
  final first = value[0];
  final last = value[value.length - 1];
  if ((first == '"' || first == "'") && first == last) return first;
  return '';
}

bool _constraintRejectsVersion(String constraintText, String targetVersion) {
  try {
    final constraint = VersionConstraint.parse(constraintText);
    final target = Version.parse(targetVersion);
    return !constraint.allows(target);
  } on FormatException {
    return false;
  }
}

void preservePulumiProviderDependencyConstraints(
  File pubspec,
  Map<String, String> constraints,
) {
  if (!pubspec.existsSync() || constraints.isEmpty) return;

  final lines = pubspec.readAsLinesSync();
  var inDependencies = false;
  var changed = false;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    if (!line.startsWith(RegExp(r'\s'))) {
      inDependencies = line.trim() == 'dependencies:';
      continue;
    }
    if (!inDependencies) continue;

    final match = _dependencyPattern.firstMatch(line);
    final constraint = constraints[match?.group(2)];
    if (match == null || constraint == null) continue;

    final replacement =
        '${match.group(1)}${match.group(2)}: '
        '$constraint${match.group(4)}';
    if (replacement != line) {
      lines[i] = replacement;
      changed = true;
    }
  }

  if (changed) pubspec.writeAsStringSync('${lines.join('\n')}\n');
}
