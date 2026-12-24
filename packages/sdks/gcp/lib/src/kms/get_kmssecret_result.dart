// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKMSSecret.
class const GetKMSSecretResult({
  final String? additionalAuthenticatedData,
  final String? ciphertext,
  final String? cryptoKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Contains the result of decrypting the provided ciphertext.
  final String? plaintext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAuthenticatedData': ?additionalAuthenticatedData,
      'ciphertext': ?ciphertext,
      'cryptoKey': ?cryptoKey,
      'id': ?id,
      'plaintext': ?plaintext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAuthenticatedData: pulumi.decodeOptional(
        map['additionalAuthenticatedData'],
        pulumi.decodeString,
      ),
      ciphertext: pulumi.decodeOptional(map['ciphertext'], pulumi.decodeString),
      cryptoKey: pulumi.decodeOptional(map['cryptoKey'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      plaintext: pulumi.decodeOptional(map['plaintext'], pulumi.decodeString),
    );
  }
}
