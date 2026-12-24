// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk encryption status for an instance.
class const DiskEncryptionStatusResponseSqladminV1beta4({
  /// This is always `sql#diskEncryptionStatus`.
  required final pulumi.Input<String> kind,

  /// KMS key version used to encrypt the Cloud SQL instance resource
  required final pulumi.Input<String> kmsKeyVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'kmsKeyVersionName': kmsKeyVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      kmsKeyVersionName: pulumi.decodeInput(
        map['kmsKeyVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
