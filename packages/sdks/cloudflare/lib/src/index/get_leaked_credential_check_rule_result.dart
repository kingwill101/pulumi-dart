// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLeakedCredentialCheckRule.
class const GetLeakedCredentialCheckRuleResult({
  /// Defines the unique ID for this custom detection.
  final String? detectionId,

  /// Defines the unique ID for this custom detection.
  final String? id,

  /// Defines ehe ruleset expression to use in matching the password in a request.
  final String? password,

  /// Defines the ruleset expression to use in matching the username in a request.
  final String? username,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectionId': ?detectionId,
      'id': ?id,
      'password': ?password,
      'username': ?username,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectionId: pulumi.decodeOptional(
        map['detectionId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
