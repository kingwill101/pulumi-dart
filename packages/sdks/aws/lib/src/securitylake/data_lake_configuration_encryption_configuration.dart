// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataLakeConfigurationEncryptionConfiguration({
  /// The ID of KMS encryption key used by Amazon Security Lake to encrypt the Security Lake object.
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
