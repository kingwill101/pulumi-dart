// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionCryptoKeyConfig({
  /// Required. The name of the key which is used to encrypt/decrypt customer data. For key
  /// in Cloud KMS, the key should be in the format of
  /// `projects/*/locations/*/keyRings/*/cryptoKeys/*`.
  required final pulumi.Input<String> keyReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyReference': keyReference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyReference: pulumi.decodeInput(
        map['keyReference'],
        pulumi.decodeString,
      ),
    );
  }
}
