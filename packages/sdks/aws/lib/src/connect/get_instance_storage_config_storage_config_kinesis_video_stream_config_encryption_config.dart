// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceStorageConfigStorageConfigKinesisVideoStreamConfigEncryptionConfig({
  /// The type of encryption. Valid Values: `KMS`.
  required final pulumi.Input<String> encryptionType,

  /// The full ARN of the encryption key. Be sure to provide the full ARN of the encryption key, not just the ID.
  required final pulumi.Input<String> keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'encryptionType': encryptionType, 'keyId': keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionType: pulumi.decodeInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
    );
  }
}
