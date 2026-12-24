// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_connection_properties_response.dart';
import 'key_vault_secret_object_response.dart';

/// KeyVault certificate properties
class const KeyVaultCertificatePropertiesResponse({
  /// KeyVault properties.
  required final pulumi.Input<KeyVaultConnectionPropertiesResponse> vault,

  /// KeyVault CA chain secret details.
  final pulumi.Input<KeyVaultSecretObjectResponse?>? vaultCaChainSecret,

  /// KeyVault Cert secret details.
  required final pulumi.Input<KeyVaultSecretObjectResponse> vaultCert,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vault':
          pulumi.Input.mapInputValue<
            KeyVaultConnectionPropertiesResponse,
            Map<String, dynamic>
          >(vault, (value) => value.toMap()),
      'vaultCaChainSecret':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretObjectResponse,
            Map<String, dynamic>
          >(vaultCaChainSecret, (value) => value.toMap()),
      'vaultCert':
          pulumi.Input.mapInputValue<
            KeyVaultSecretObjectResponse,
            Map<String, dynamic>
          >(vaultCert, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vault: pulumi.decodeObjectInput(
        map['vault'],
        KeyVaultConnectionPropertiesResponse.fromMap,
      ),
      vaultCaChainSecret: pulumi.decodeOptionalObjectInput(
        map['vaultCaChainSecret'],
        KeyVaultSecretObjectResponse.fromMap,
      ),
      vaultCert: pulumi.decodeObjectInput(
        map['vaultCert'],
        KeyVaultSecretObjectResponse.fromMap,
      ),
    );
  }
}
