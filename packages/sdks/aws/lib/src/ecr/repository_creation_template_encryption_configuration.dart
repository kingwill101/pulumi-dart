// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryCreationTemplateEncryptionConfiguration({
  /// Encryption type to use for any created repositories. Valid values are `AES256`, `KMS`, and `KMS_DSSE`. Defaults to `AES256`.
  final pulumi.Input<String?>? encryptionType,

  /// ARN of the KMS key to use when `encryptionType` is `KMS` or `KMS_DSSE`. If not specified, uses the default AWS managed key for ECR.
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionType': ?encryptionType,
      'kmsKey': ?kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
