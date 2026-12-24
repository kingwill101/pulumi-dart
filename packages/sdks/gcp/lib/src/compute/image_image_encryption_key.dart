// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageImageEncryptionKey({
  /// The self link of the encryption key that is stored in Google Cloud
  /// KMS.
  final pulumi.Input<String?>? kmsKeySelfLink,

  /// The service account being used for the encryption request for the
  /// given KMS key. If absent, the Compute Engine default service
  /// account is used.
  final pulumi.Input<String?>? kmsKeyServiceAccount,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? rawKey,

  /// Specifies a 256-bit customer-supplied encryption key, encoded in
  /// RFC 4648 base64 to either encrypt or decrypt this resource.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? rsaEncryptedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySelfLink': ?kmsKeySelfLink,
      'kmsKeyServiceAccount': ?kmsKeyServiceAccount,
      'rawKey': ?rawKey,
      'rsaEncryptedKey': ?rsaEncryptedKey,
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
      rsaEncryptedKey: pulumi.decodeOptionalInput(
        map['rsaEncryptedKey'],
        pulumi.decodeString,
      ),
    );
  }
}
