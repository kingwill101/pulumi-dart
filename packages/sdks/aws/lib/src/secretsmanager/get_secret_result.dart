// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecret.
class const GetSecretResult({
  final String? arn,

  /// Created date of the secret in UTC.
  final String? createdDate,

  /// Description of the secret.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// KMS Customer Master Key (CMK) associated with the secret.
  final String? kmsKeyId,

  /// Last updated date of the secret in UTC.
  final String? lastChangedDate,
  final String? name,

  /// Resource-based policy document that's attached to the secret.
  final String? policy,
  final String? region,

  /// Tags of the secret.
  final Map<String, String>? tags,

  /// Type of secret for managed external secrets.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'description': ?description,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'lastChangedDate': ?lastChangedDate,
      'name': ?name,
      'policy': ?policy,
      'region': ?region,
      'tags': ?tags,
      'type': ?type,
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
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      lastChangedDate: pulumi.decodeOptional(
        map['lastChangedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
