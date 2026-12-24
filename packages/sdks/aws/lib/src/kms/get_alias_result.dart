// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAlias.
class const GetAliasResult({
  /// ARN of the key alias.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// ARN pointed to by the alias.
  final String? targetKeyArn,

  /// Key identifier pointed to by the alias.
  final String? targetKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'targetKeyArn': ?targetKeyArn,
      'targetKeyId': ?targetKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      targetKeyArn: pulumi.decodeOptional(
        map['targetKeyArn'],
        pulumi.decodeString,
      ),
      targetKeyId: pulumi.decodeOptional(
        map['targetKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
