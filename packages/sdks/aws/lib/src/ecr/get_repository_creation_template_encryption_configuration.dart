// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryCreationTemplateEncryptionConfiguration({
  /// Encryption type to use for any created repositories, either `AES256` or `KMS`.
  required final pulumi.Input<String> encryptionType,

  /// If `encryptionType` is `KMS`, the ARN of the KMS key used.
  required final pulumi.Input<String> kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionType': encryptionType,
      'kmsKey': kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionType: pulumi.decodeInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
