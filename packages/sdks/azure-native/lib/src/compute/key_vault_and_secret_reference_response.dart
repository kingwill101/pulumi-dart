// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_vault_response.dart';

/// Key Vault Secret Url and vault id of the encryption key
class const KeyVaultAndSecretReferenceResponse({
  /// Url pointing to a key or secret in KeyVault
  required final pulumi.Input<String> secretUrl,

  /// Resource id of the KeyVault containing the key or secret
  required final pulumi.Input<SourceVaultResponse> sourceVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretUrl': secretUrl,
      'sourceVault':
          pulumi.Input.mapInputValue<SourceVaultResponse, Map<String, dynamic>>(
            sourceVault,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretUrl: pulumi.decodeInput(map['secretUrl'], pulumi.decodeString),
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        SourceVaultResponse.fromMap,
      ),
    );
  }
}
