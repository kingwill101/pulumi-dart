// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_reference.dart';

/// Azure Key Vault parameter reference.
class const KeyVaultParameterReference({
  /// Azure Key Vault reference.
  required final pulumi.Input<KeyVaultReference> keyVault,

  /// Azure Key Vault secret name.
  required final pulumi.Input<String> secretName,

  /// Azure Key Vault secret version.
  final pulumi.Input<String?>? secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVault':
          pulumi.Input.mapInputValue<KeyVaultReference, Map<String, dynamic>>(
            keyVault,
            (value) => value.toMap(),
          ),
      'secretName': secretName,
      'secretVersion': ?secretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVault: pulumi.decodeObjectInput(
        map['keyVault'],
        KeyVaultReference.fromMap,
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
