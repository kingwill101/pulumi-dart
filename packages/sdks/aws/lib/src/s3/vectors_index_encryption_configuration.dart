// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VectorsIndexEncryptionConfiguration({
  /// KMS customer managed key ID to use for the encryption configuration. This parameter is allowed if and only if `sseType` is set to `aws:kms`. To specify the KMS key, you must use the format of the KMS key ARN.
  required final pulumi.Input<String> kmsKeyArn,

  /// Type of encryption to use. Valid values: `AES256`, `aws:kms`. Defaults to `AES256`.
  required final pulumi.Input<String> sseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyArn': kmsKeyArn, 'sseType': sseType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
      sseType: pulumi.decodeInput(map['sseType'], pulumi.decodeString),
    );
  }
}
