// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EncryptionInfo describes the encryption information of a cluster or a backup.
class const EncryptionInfoResponseAlloydbV1alpha({
  /// Type of encryption.
  required final pulumi.Input<String> encryptionType,

  /// Cloud KMS key versions that are being used to protect the database or the backup.
  required final pulumi.Input<List<String>> kmsKeyVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionType': encryptionType,
      'kmsKeyVersions': kmsKeyVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionType: pulumi.decodeInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      kmsKeyVersions: pulumi.decodeInput(
        map['kmsKeyVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
