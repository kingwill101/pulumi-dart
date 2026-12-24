// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_reference_response.dart';

/// Reference to a Key Vault secret.
class const SecretValueReferenceResponse({
  /// Specifies the reference to a given Azure Key Vault.
  required final pulumi.Input<KeyVaultReferenceResponse> keyVault,

  /// Name of the secret.
  required final pulumi.Input<String> secretName,

  /// The version of the secret to use. If left blank, the latest version of the secret is used.
  final pulumi.Input<String?>? secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVault':
          pulumi.Input.mapInputValue<
            KeyVaultReferenceResponse,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'secretName': secretName,
      'secretVersion': ?secretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVault: pulumi.decodeObjectInput(
        map['keyVault'],
        KeyVaultReferenceResponse.fromMap,
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
