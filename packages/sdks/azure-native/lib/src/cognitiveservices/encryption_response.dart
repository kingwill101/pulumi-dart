// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_properties_response.dart';

/// Properties to configure Encryption
class EncryptionResponse {
  /// Enumerates the possible value of keySource for Encryption
  final pulumi.Input<String?>? keySource;

  /// Properties of KeyVault
  final pulumi.Input<KeyVaultPropertiesResponse?>? keyVaultProperties;

  /// Creates a new [EncryptionResponse].
  /// [keySource] Enumerates the possible value of keySource for Encryption
  /// [keyVaultProperties] Properties of KeyVault
  new({pulumi.Input<String?>? keySource, this.keyVaultProperties})
    : keySource = keySource ?? pulumi.Input.fromValue('Microsoft.KeyVault');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keySource': ?keySource,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keySource: pulumi.decodeOptionalInput(
        map['keySource'],
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
    );
  }
}
