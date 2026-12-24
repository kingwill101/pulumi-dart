// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KMSEnvMapResponse({
  /// The value of the cipherText response from the `encrypt` method.
  required final pulumi.Input<String> cipherText,

  /// The name of the KMS key that will be used to decrypt the cipher text.
  required final pulumi.Input<String> keyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cipherText': cipherText, 'keyName': keyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipherText: pulumi.decodeInput(map['cipherText'], pulumi.decodeString),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
    );
  }
}
