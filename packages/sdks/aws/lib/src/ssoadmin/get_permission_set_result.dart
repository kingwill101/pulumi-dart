// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPermissionSet.
class const GetPermissionSetResult({
  final String? arn,
  final String? createdDate,

  /// Description of the Permission Set.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceArn,
  final String? name,
  final String? region,

  /// Relay state URL used to redirect users within the application during the federation authentication process.
  final String? relayState,

  /// Length of time that the application user sessions are valid in the ISO-8601 standard.
  final String? sessionDuration,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'description': ?description,
      'id': ?id,
      'instanceArn': ?instanceArn,
      'name': ?name,
      'region': ?region,
      'relayState': ?relayState,
      'sessionDuration': ?sessionDuration,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceArn: pulumi.decodeOptional(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      relayState: pulumi.decodeOptional(map['relayState'], pulumi.decodeString),
      sessionDuration: pulumi.decodeOptional(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
