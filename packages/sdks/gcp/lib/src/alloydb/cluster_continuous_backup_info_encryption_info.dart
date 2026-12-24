// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterContinuousBackupInfoEncryptionInfo({
  /// (Output)
  /// Output only. Type of encryption.
  final pulumi.Input<String?>? encryptionType,

  /// (Output)
  /// Output only. Cloud KMS key versions that are being used to protect the database or the backup.
  final pulumi.Input<List<String>?>? kmsKeyVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionType': ?encryptionType,
      'kmsKeyVersions': ?kmsKeyVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      kmsKeyVersions: pulumi.decodeOptionalInput(
        map['kmsKeyVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
