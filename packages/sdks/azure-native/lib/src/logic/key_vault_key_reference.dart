// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference_key_vault.dart';

/// The reference to the key vault key.
class const KeyVaultKeyReference({
  /// The private key name in key vault.
  required final pulumi.Input<String> keyName,

  /// The key vault reference.
  required final pulumi.Input<KeyVaultKeyReferenceKeyVault> keyVault,

  /// The private key version in key vault.
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVault':
          pulumi.Input.mapInputValue<
            KeyVaultKeyReferenceKeyVault,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVault: pulumi.decodeObjectInput(
        map['keyVault'],
        KeyVaultKeyReferenceKeyVault.fromMap,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
