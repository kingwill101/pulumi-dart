// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionDiskSourceSnapshotEncryptionKey({
  /// The name of the encryption key that is stored in Google Cloud KMS.
  required final pulumi.Input<String> kmsKeyName,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  required final pulumi.Input<String> rawKey,

  /// The RFC 4648 base64 encoded SHA-256 hash of the customer-supplied
  /// encryption key that protects this resource.
  required final pulumi.Input<String> sha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': kmsKeyName,
      'rawKey': rawKey,
      'sha256': sha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      rawKey: pulumi.decodeInput(map['rawKey'], pulumi.decodeString),
      sha256: pulumi.decodeInput(map['sha256'], pulumi.decodeString),
    );
  }
}
