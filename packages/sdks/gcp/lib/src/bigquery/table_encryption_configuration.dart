// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableEncryptionConfiguration({
  /// The self link or full name of a key which should be used to
  /// encrypt this table.  Note that the default bigquery service account will need to have
  /// encrypt/decrypt permissions on this key - you may want to see the
  /// `gcp.bigquery.getDefaultServiceAccount` datasource and the
  /// `gcp.kms.CryptoKeyIAMBinding` resource.
  required final pulumi.Input<String> kmsKeyName,

  /// The self link or full name of the kms key version used to encrypt this table.
  final pulumi.Input<String?>? kmsKeyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': kmsKeyName,
      'kmsKeyVersion': ?kmsKeyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      kmsKeyVersion: pulumi.decodeOptionalInput(
        map['kmsKeyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
