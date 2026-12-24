// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGlobalRulestackChangeLog.
class const GetGlobalRulestackChangeLogResult({
  /// list of changes
  final List<String>? changes,

  /// lastCommitted timestamp
  final String? lastCommitted,

  /// lastModified timestamp
  final String? lastModified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changes': ?changes,
      'lastCommitted': ?lastCommitted,
      'lastModified': ?lastModified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changes: pulumi.decodeOptional(
        map['changes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastCommitted: pulumi.decodeOptional(
        map['lastCommitted'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
    );
  }
}
