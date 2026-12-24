// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk encryption status for an instance.
class const DiskEncryptionStatusSqladminV1beta4({
  /// This is always `sql#diskEncryptionStatus`.
  final pulumi.Input<String?>? kind,

  /// KMS key version used to encrypt the Cloud SQL instance resource
  final pulumi.Input<String?>? kmsKeyVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'kmsKeyVersionName': ?kmsKeyVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      kmsKeyVersionName: pulumi.decodeOptionalInput(
        map['kmsKeyVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
