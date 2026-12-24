// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationEncryptionConfiguration({
  /// Identifier of the AWS KMS key that is used to encrypt your data. Amazon Q doesn't support asymmetric keys.
  required final pulumi.Input<String> kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyId': kmsKeyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
    );
  }
}
