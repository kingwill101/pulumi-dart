// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_vault_response.dart';

/// Key Vault Key Url and vault id of KeK, KeK is optional and when provided is used to unwrap the encryptionKey
class const KeyVaultAndKeyReferenceResponse({
  /// Url pointing to a key or secret in KeyVault
  required final pulumi.Input<String> keyUrl,

  /// Resource id of the KeyVault containing the key or secret
  required final pulumi.Input<SourceVaultResponse> sourceVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyUrl': keyUrl,
      'sourceVault':
          pulumi.Input.mapInputValue<SourceVaultResponse, Map<String, dynamic>>(
            sourceVault,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        SourceVaultResponse.fromMap,
      ),
    );
  }
}
