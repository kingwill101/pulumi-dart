// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKMSSecretAsymmetric.
class const GetKMSSecretAsymmetricResult({
  final String? ciphertext,

  /// Contains the crc32 checksum of the provided ciphertext.
  final String? crc32,
  final String? cryptoKeyVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Contains the result of decrypting the provided ciphertext.
  final String? plaintext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphertext': ?ciphertext,
      'crc32': ?crc32,
      'cryptoKeyVersion': ?cryptoKeyVersion,
      'id': ?id,
      'plaintext': ?plaintext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphertext: pulumi.decodeOptional(map['ciphertext'], pulumi.decodeString),
      crc32: pulumi.decodeOptional(map['crc32'], pulumi.decodeString),
      cryptoKeyVersion: pulumi.decodeOptional(
        map['cryptoKeyVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      plaintext: pulumi.decodeOptional(map['plaintext'], pulumi.decodeString),
    );
  }
}
