// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceBootDiskInitializeParamSourceSnapshotEncryptionKey({
  /// The self link of the encryption key that is stored in Google Cloud KMS. Only one of kms_key_self_link, rsaEncryptedKey and rawKey may be set.
  required final pulumi.Input<String> kmsKeySelfLink,

  /// The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used.
  required final pulumi.Input<String> kmsKeyServiceAccount,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to either encrypt or decrypt this resource. Only one of kms_key_self_link, rsaEncryptedKey and rawKey may be set.
  required final pulumi.Input<String> rawKey,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, rsaEncryptedKey and rawKey may be set.
  required final pulumi.Input<String> rsaEncryptedKey,

  /// The SHA256 hash of the encryption key used to encrypt this disk.
  required final pulumi.Input<String> sha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySelfLink': kmsKeySelfLink,
      'kmsKeyServiceAccount': kmsKeyServiceAccount,
      'rawKey': rawKey,
      'rsaEncryptedKey': rsaEncryptedKey,
      'sha256': sha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeySelfLink: pulumi.decodeInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      kmsKeyServiceAccount: pulumi.decodeInput(
        map['kmsKeyServiceAccount'],
        pulumi.decodeString,
      ),
      rawKey: pulumi.decodeInput(map['rawKey'], pulumi.decodeString),
      rsaEncryptedKey: pulumi.decodeInput(
        map['rsaEncryptedKey'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeInput(map['sha256'], pulumi.decodeString),
    );
  }
}
