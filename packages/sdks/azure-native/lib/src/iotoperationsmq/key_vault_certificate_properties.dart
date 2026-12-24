// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_connection_properties.dart';
import 'key_vault_secret_object.dart';

/// KeyVault certificate properties
class const KeyVaultCertificateProperties({
  /// KeyVault properties.
  required final pulumi.Input<KeyVaultConnectionProperties> vault,

  /// KeyVault CA chain secret details.
  final pulumi.Input<KeyVaultSecretObject?>? vaultCaChainSecret,

  /// KeyVault Cert secret details.
  required final pulumi.Input<KeyVaultSecretObject> vaultCert,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vault':
          pulumi.Input.mapInputValue<
            KeyVaultConnectionProperties,
            Map<String, dynamic>
          >(vault, (value) => value.toMap()),
      'vaultCaChainSecret':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretObject,
            Map<String, dynamic>
          >(vaultCaChainSecret, (value) => value.toMap()),
      'vaultCert':
          pulumi.Input.mapInputValue<
            KeyVaultSecretObject,
            Map<String, dynamic>
          >(vaultCert, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vault: pulumi.decodeObjectInput(
        map['vault'],
        KeyVaultConnectionProperties.fromMap,
      ),
      vaultCaChainSecret: pulumi.decodeOptionalObjectInput(
        map['vaultCaChainSecret'],
        KeyVaultSecretObject.fromMap,
      ),
      vaultCert: pulumi.decodeObjectInput(
        map['vaultCert'],
        KeyVaultSecretObject.fromMap,
      ),
    );
  }
}
