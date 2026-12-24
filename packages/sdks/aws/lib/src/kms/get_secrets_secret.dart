// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretsSecret({
  /// Mapping that makes up the Encryption Context for the secret.
  final pulumi.Input<Map<String, String>?>? context,

  /// Encryption algorithm used to decrypt the ciphertext. This parameter is required only when the ciphertext was encrypted under an asymmetric KMS key. Valid Values: SYMMETRIC_DEFAULT | RSAES_OAEP_SHA_1 | RSAES_OAEP_SHA_256 | SM2PKE
  final pulumi.Input<String?>? encryptionAlgorithm,

  /// List of Grant Tokens for the secret.
  final pulumi.Input<List<String>?>? grantTokens,

  /// KMS key that AWS KMS uses to decrypt the ciphertext. This parameter is required only when the ciphertext was encrypted under an asymmetric KMS key.
  final pulumi.Input<String?>? keyId,

  /// Name to export this secret under in the attributes.
  required final pulumi.Input<String> name,

  /// Base64 encoded payload, as returned from a KMS encrypt operation.
  required final pulumi.Input<String> payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'encryptionAlgorithm': ?encryptionAlgorithm,
      'grantTokens': ?grantTokens,
      'keyId': ?keyId,
      'name': name,
      'payload': payload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(
        map['context'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionAlgorithm: pulumi.decodeOptionalInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      grantTokens: pulumi.decodeOptionalInput(
        map['grantTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
    );
  }
}
