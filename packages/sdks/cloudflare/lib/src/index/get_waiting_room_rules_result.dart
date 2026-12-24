// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWaitingRoomRules.
class const GetWaitingRoomRulesResult({
  /// The action to take when the expression matches.
  /// Available values: "bypass*waiting*room".
  final String? action,

  /// The description of the rule.
  final String? description,

  /// When set to true, the rule is enabled.
  final bool? enabled,

  /// Criteria defining when there is a match for the current rule.
  final String? expression,

  /// The ID of this resource.
  final String? id,
  final String? lastUpdated,

  /// The version of the rule.
  final String? version,
  final String? waitingRoomId,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'id': ?id,
      'lastUpdated': ?lastUpdated,
      'version': ?version,
      'waitingRoomId': ?waitingRoomId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      waitingRoomId: pulumi.decodeOptional(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
