// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// .
class const ClientEncryptionIncludedPathResponse({
  /// The identifier of the Client Encryption Key to be used to encrypt the path.
  required final pulumi.Input<String> clientEncryptionKeyId,

  /// The encryption algorithm which will be used. Eg - AEAD_AES_256_CBC_HMAC_SHA256.
  required final pulumi.Input<String> encryptionAlgorithm,

  /// The type of encryption to be performed. Eg - Deterministic, Randomized.
  required final pulumi.Input<String> encryptionType,

  /// Path that needs to be encrypted.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientEncryptionKeyId': clientEncryptionKeyId,
      'encryptionAlgorithm': encryptionAlgorithm,
      'encryptionType': encryptionType,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientEncryptionKeyId: pulumi.decodeInput(
        map['clientEncryptionKeyId'],
        pulumi.decodeString,
      ),
      encryptionAlgorithm: pulumi.decodeInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      encryptionType: pulumi.decodeInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
