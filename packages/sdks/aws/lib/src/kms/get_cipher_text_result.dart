// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCipherText.
class const GetCipherTextResult({
  /// Base64 encoded ciphertext
  final String? ciphertextBlob,
  final Map<String, String>? context,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyId,
  final String? plaintext,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphertextBlob': ?ciphertextBlob,
      'context': ?context,
      'id': ?id,
      'keyId': ?keyId,
      'plaintext': ?plaintext,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphertextBlob: pulumi.decodeOptional(
        map['ciphertextBlob'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptional(
        map['context'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
      plaintext: pulumi.decodeOptional(map['plaintext'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
