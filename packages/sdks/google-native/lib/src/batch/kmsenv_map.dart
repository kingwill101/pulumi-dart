// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KMSEnvMap({
  /// The value of the cipherText response from the `encrypt` method.
  final pulumi.Input<String?>? cipherText,

  /// The name of the KMS key that will be used to decrypt the cipher text.
  final pulumi.Input<String?>? keyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cipherText': ?cipherText, 'keyName': ?keyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipherText: pulumi.decodeOptionalInput(
        map['cipherText'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
    );
  }
}
