// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVault.
class const GetVaultResult({
  /// ARN of the vault.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Server-side encryption key that is used to protect your backups.
  final String? kmsKeyArn,
  final String? name,

  /// Number of recovery points that are stored in a backup vault.
  final int? recoveryPoints,
  final String? region,

  /// Metadata that you can assign to help organize the resources that you create.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'recoveryPoints': ?recoveryPoints,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recoveryPoints: pulumi.decodeOptional(
        map['recoveryPoints'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
