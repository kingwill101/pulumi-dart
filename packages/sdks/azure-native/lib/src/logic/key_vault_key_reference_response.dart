// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference_response_key_vault.dart';

/// The reference to the key vault key.
class const KeyVaultKeyReferenceResponse({
  /// The private key name in key vault.
  required final pulumi.Input<String> keyName,

  /// The key vault reference.
  required final pulumi.Input<KeyVaultKeyReferenceResponseKeyVault> keyVault,

  /// The private key version in key vault.
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVault':
          pulumi.Input.mapInputValue<
            KeyVaultKeyReferenceResponseKeyVault,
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
        KeyVaultKeyReferenceResponseKeyVault.fromMap,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
