// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption settings for the cluster.
class const EncryptionConfigResponseDataprocV1beta2({
  /// Optional. The Cloud KMS key name to use for PD disk encryption for all instances in the cluster.
  required final pulumi.Input<String> gcePdKmsKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gcePdKmsKeyName': gcePdKmsKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcePdKmsKeyName: pulumi.decodeInput(
        map['gcePdKmsKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
