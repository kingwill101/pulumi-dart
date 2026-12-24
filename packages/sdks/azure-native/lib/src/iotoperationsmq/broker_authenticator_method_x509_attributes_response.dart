// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_properties_response.dart';

/// BrokerAuthenticatorMethodX509Attributes properties. NOTE - Enum only type supported at a time.
class const BrokerAuthenticatorMethodX509AttributesResponse({
  /// Keyvault x509 attributes secret properties.
  final pulumi.Input<KeyVaultSecretPropertiesResponse?>? keyVault,

  /// Secret where x509 attributes are stored.
  final pulumi.Input<String?>? secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretPropertiesResponse,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        KeyVaultSecretPropertiesResponse.fromMap,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}
