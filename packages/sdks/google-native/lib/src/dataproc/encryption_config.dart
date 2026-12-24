// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption settings for the cluster.
class const EncryptionConfig({
  /// Optional. The Cloud KMS key name to use for PD disk encryption for all instances in the cluster.
  final pulumi.Input<String?>? gcePdKmsKeyName,

  /// Optional. The Cloud KMS key name to use for encrypting customer core content in spanner and cluster PD disk for all instances in the cluster.
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcePdKmsKeyName': ?gcePdKmsKeyName,
      'kmsKey': ?kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcePdKmsKeyName: pulumi.decodeOptionalInput(
        map['gcePdKmsKeyName'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
