// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionDiskDiskEncryptionKey({
  /// The name of the encryption key that is stored in Google Cloud KMS.
  ///
  /// Specify the key without a '/cryptoKeyVersions/' suffix.
  required final pulumi.Input<String> kmsKeyName,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  required final pulumi.Input<String> rawKey,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  required final pulumi.Input<String> rawKeyWo,

  /// Triggers update of 'raw_key_wo' write-only. Increment this value when an update to 'raw_key_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> rawKeyWoVersion,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit
  /// customer-supplied encryption key to either encrypt or decrypt
  /// this resource. You can provide either the rawKey or the rsaEncryptedKey.
  required final pulumi.Input<String> rsaEncryptedKey,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit
  /// customer-supplied encryption key to either encrypt or decrypt
  /// this resource. You can provide either the rawKey or the rsaEncryptedKey.
  required final pulumi.Input<String> rsaEncryptedKeyWo,

  /// Triggers update of 'rsa_encrypted_key_wo' write-only. Increment this value when an update to 'rsa_encrypted_key_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> rsaEncryptedKeyWoVersion,

  /// The RFC 4648 base64 encoded SHA-256 hash of the customer-supplied
  /// encryption key that protects this resource.
  required final pulumi.Input<String> sha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': kmsKeyName,
      'rawKey': rawKey,
      'rawKeyWo': rawKeyWo,
      'rawKeyWoVersion': rawKeyWoVersion,
      'rsaEncryptedKey': rsaEncryptedKey,
      'rsaEncryptedKeyWo': rsaEncryptedKeyWo,
      'rsaEncryptedKeyWoVersion': rsaEncryptedKeyWoVersion,
      'sha256': sha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      rawKey: pulumi.decodeInput(map['rawKey'], pulumi.decodeString),
      rawKeyWo: pulumi.decodeInput(map['rawKeyWo'], pulumi.decodeString),
      rawKeyWoVersion: pulumi.decodeInput(
        map['rawKeyWoVersion'],
        pulumi.decodeString,
      ),
      rsaEncryptedKey: pulumi.decodeInput(
        map['rsaEncryptedKey'],
        pulumi.decodeString,
      ),
      rsaEncryptedKeyWo: pulumi.decodeInput(
        map['rsaEncryptedKeyWo'],
        pulumi.decodeString,
      ),
      rsaEncryptedKeyWoVersion: pulumi.decodeInput(
        map['rsaEncryptedKeyWoVersion'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeInput(map['sha256'], pulumi.decodeString),
    );
  }
}
