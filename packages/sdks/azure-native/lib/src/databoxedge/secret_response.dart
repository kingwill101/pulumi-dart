// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret_response.dart';

/// Holds device secret either as a KeyVault reference or as an encrypted value.
class const SecretResponse({
  /// Encrypted (using device public key) secret value.
  final pulumi.Input<AsymmetricEncryptedSecretResponse?>? encryptedSecret,

  /// Id of the Key-Vault where secret is stored (ex: secrets/AuthClientSecret/82ef4346187a4033a10d629cde07d740).
  final pulumi.Input<String?>? keyVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedSecret':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecretResponse,
            Map<String, dynamic>
          >(encryptedSecret, (value) => value.toMap()),
      'keyVaultId': ?keyVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedSecret: pulumi.decodeOptionalObjectInput(
        map['encryptedSecret'],
        AsymmetricEncryptedSecretResponse.fromMap,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
