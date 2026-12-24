// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption message describes the details of the applied encryption.
class const EncryptionResponseVmmigrationV1alpha1({
  /// The name of the encryption key that is stored in Google Cloud KMS.
  required final pulumi.Input<String> kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKey': kmsKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString));
  }
}
