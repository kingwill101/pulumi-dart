// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKMSSecretCiphertext.
class const GetKMSSecretCiphertextResult({
  /// Contains the result of encrypting the provided plaintext, encoded in base64.
  final String? ciphertext,
  final String? cryptoKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? plaintext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphertext': ?ciphertext,
      'cryptoKey': ?cryptoKey,
      'id': ?id,
      'plaintext': ?plaintext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphertext: pulumi.decodeOptional(map['ciphertext'], pulumi.decodeString),
      cryptoKey: pulumi.decodeOptional(map['cryptoKey'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      plaintext: pulumi.decodeOptional(map['plaintext'], pulumi.decodeString),
    );
  }
}
