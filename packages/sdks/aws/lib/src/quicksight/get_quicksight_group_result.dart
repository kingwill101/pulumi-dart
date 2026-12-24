// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getQuicksightGroup.
class const GetQuicksightGroupResult({
  /// ARN for the group.
  final String? arn,
  final String? awsAccountId,

  /// Group description.
  final String? description,
  final String? groupName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? namespace,

  /// Principal ID of the group.
  final String? principalId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'description': ?description,
      'groupName': ?groupName,
      'id': ?id,
      'namespace': ?namespace,
      'principalId': ?principalId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptional(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeOptional(map['groupName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
