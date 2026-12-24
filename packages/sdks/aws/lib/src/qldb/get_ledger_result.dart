// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLedger.
class const GetLedgerResult({
  /// ARN of the QLDB Ledger.
  final String? arn,

  /// Deletion protection setting of the QLDB Ledger.
  final bool? deletionProtection,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// KMS key used for encryption of data at rest in the ledger.
  final String? kmsKey,
  final String? name,

  /// Permissions mode of the QLDB Ledger.
  final String? permissionsMode,
  final String? region,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deletionProtection': ?deletionProtection,
      'id': ?id,
      'kmsKey': ?kmsKey,
      'name': ?name,
      'permissionsMode': ?permissionsMode,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissionsMode: pulumi.decodeOptional(
        map['permissionsMode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
