// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference_source_vault.dart';

/// Describes a reference to key vault key.
class const KeyVaultKeyReference({
  /// The URL referencing a key encryption key in key vault.
  required final pulumi.Input<String> keyUrl,

  /// Describes a resource Id to source key vault.
  required final pulumi.Input<KeyVaultKeyReferenceSourceVault> sourceVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyUrl': keyUrl,
      'sourceVault':
          pulumi.Input.mapInputValue<
            KeyVaultKeyReferenceSourceVault,
            Map<String, dynamic>
          >(sourceVault, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        KeyVaultKeyReferenceSourceVault.fromMap,
      ),
    );
  }
}
