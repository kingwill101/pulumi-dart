// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionCacheBehavior({
  /// Cache behavior for the specified path. Valid values: `cache`, `dont-cache`.
  required final pulumi.Input<String> behavior,

  /// Path to a directory or file to cache, or not cache. Use an asterisk symbol to specify wildcard directories (`path/to/assets/*`), and file types (`*.html`, `*.jpg`, `*.js`). Directories and file paths are case-sensitive.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behavior': behavior, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
