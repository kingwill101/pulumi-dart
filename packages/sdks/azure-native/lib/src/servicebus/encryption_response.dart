// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_properties_response.dart';

/// Properties to configure Encryption
class EncryptionResponse {
  /// Enumerates the possible value of keySource for Encryption
  final pulumi.Input<String?>? keySource;

  /// Properties of KeyVault
  final pulumi.Input<List<KeyVaultPropertiesResponse>?>? keyVaultProperties;

  /// Enable Infrastructure Encryption (Double Encryption)
  final pulumi.Input<bool?>? requireInfrastructureEncryption;

  /// Creates a new [EncryptionResponse].
  /// [keySource] Enumerates the possible value of keySource for Encryption
  /// [keyVaultProperties] Properties of KeyVault
  /// [requireInfrastructureEncryption] Enable Infrastructure Encryption (Double Encryption)
  new({
    pulumi.Input<String?>? keySource,
    this.keyVaultProperties,
    this.requireInfrastructureEncryption,
  }) : keySource = keySource ?? pulumi.Input.fromValue('Microsoft.KeyVault');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keySource': ?keySource,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeyVaultPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            keyVaultProperties,
            (value) =>
                pulumi.Input.encodeList<
                  KeyVaultPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requireInfrastructureEncryption': ?requireInfrastructureEncryption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keySource: pulumi.decodeOptionalInput(
        map['keySource'],
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalInput(
        map['keyVaultProperties'],
        (value) =>
            pulumi.decodeObjectList(value, KeyVaultPropertiesResponse.fromMap),
      ),
      requireInfrastructureEncryption: pulumi.decodeOptionalInput(
        map['requireInfrastructureEncryption'],
        pulumi.decodeBool,
      ),
    );
  }
}
