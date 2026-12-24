// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DiskDiskEncryptionKey({
  /// The self link of the encryption key used to encrypt the disk. Also called KmsKeyName
  /// in the cloud console. Your project's Compute Engine System service account
  /// (`service-{{PROJECT_NUMBER}}@compute-system.iam.gserviceaccount.com`) must have
  /// `roles/cloudkms.cryptoKeyEncrypterDecrypter` to use this feature.
  /// See https://cloud.google.com/compute/docs/disks/customer-managed-encryption#encrypt_a_new_persistent_disk_with_your_own_keys
  /// Specify the key without a `/cryptoKeyVersions/` suffix.
  final pulumi.Input<String?>? kmsKeySelfLink,

  /// The service account used for the encryption request for the given KMS key.
  /// If absent, the Compute Engine Service Agent service account is used.
  final pulumi.Input<String?>? kmsKeyServiceAccount,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? rawKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `rawKey` or `rawKeyWo` can only be set.
  final pulumi.Input<String?>? rawKeyWo,

  /// Triggers update of `rawKeyWo` write-only. Increment this value when an update to `rawKeyWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? rawKeyWoVersion,

  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit
  /// customer-supplied encryption key to either encrypt or decrypt
  /// this resource. You can provide either the rawKey or the rsaEncryptedKey.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? rsaEncryptedKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit
  /// customer-supplied encryption key to either encrypt or decrypt
  /// this resource. You can provide either the rawKey or the rsaEncryptedKey.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `rsaEncryptedKey` or `rsaEncryptedKeyWo` can only be set.
  final pulumi.Input<String?>? rsaEncryptedKeyWo,

  /// Triggers update of `rsaEncryptedKeyWo` write-only. Increment this value when an update to `rsaEncryptedKeyWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? rsaEncryptedKeyWoVersion,

  /// (Output)
  /// The RFC 4648 base64 encoded SHA-256 hash of the customer-supplied
  /// encryption key that protects this resource.
  final pulumi.Input<String?>? sha256,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySelfLink': ?kmsKeySelfLink,
      'kmsKeyServiceAccount': ?kmsKeyServiceAccount,
      'rawKey': ?rawKey,
      'rawKeyWo': ?rawKeyWo,
      'rawKeyWoVersion': ?rawKeyWoVersion,
      'rsaEncryptedKey': ?rsaEncryptedKey,
      'rsaEncryptedKeyWo': ?rsaEncryptedKeyWo,
      'rsaEncryptedKeyWoVersion': ?rsaEncryptedKeyWoVersion,
      'sha256': ?sha256,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeySelfLink: pulumi.decodeOptionalInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      kmsKeyServiceAccount: pulumi.decodeOptionalInput(
        map['kmsKeyServiceAccount'],
        pulumi.decodeString,
      ),
      rawKey: pulumi.decodeOptionalInput(map['rawKey'], pulumi.decodeString),
      rawKeyWo: pulumi.decodeOptionalInput(
        map['rawKeyWo'],
        pulumi.decodeString,
      ),
      rawKeyWoVersion: pulumi.decodeOptionalInput(
        map['rawKeyWoVersion'],
        pulumi.decodeString,
      ),
      rsaEncryptedKey: pulumi.decodeOptionalInput(
        map['rsaEncryptedKey'],
        pulumi.decodeString,
      ),
      rsaEncryptedKeyWo: pulumi.decodeOptionalInput(
        map['rsaEncryptedKeyWo'],
        pulumi.decodeString,
      ),
      rsaEncryptedKeyWoVersion: pulumi.decodeOptionalInput(
        map['rsaEncryptedKeyWoVersion'],
        pulumi.decodeString,
      ),
      sha256: pulumi.decodeOptionalInput(map['sha256'], pulumi.decodeString),
    );
  }
}
