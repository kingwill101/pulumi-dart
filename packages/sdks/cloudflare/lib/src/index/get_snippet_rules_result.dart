// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSnippetRules.
class const GetSnippetRulesResult({
  /// Use this field to specify the unique ID of the zone.
  final String? id,

  /// Use this field to specify the unique ID of the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
