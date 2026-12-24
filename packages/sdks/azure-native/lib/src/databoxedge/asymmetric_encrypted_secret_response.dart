// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represent the secrets intended for encryption with asymmetric key pair.
class const AsymmetricEncryptedSecretResponse({
  /// The algorithm used to encrypt "Value".
  required final pulumi.Input<String> encryptionAlgorithm,

  /// Thumbprint certificate used to encrypt \"Value\". If the value is unencrypted, it will be null.
  final pulumi.Input<String?>? encryptionCertThumbprint,

  /// The value of the secret.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAlgorithm': encryptionAlgorithm,
      'encryptionCertThumbprint': ?encryptionCertThumbprint,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAlgorithm: pulumi.decodeInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      encryptionCertThumbprint: pulumi.decodeOptionalInput(
        map['encryptionCertThumbprint'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
