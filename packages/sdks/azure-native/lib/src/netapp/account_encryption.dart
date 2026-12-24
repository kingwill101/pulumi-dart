// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_identity.dart';
import 'key_vault_properties.dart';

/// Encryption settings
class AccountEncryption {
  /// Identity used to authenticate to KeyVault. Applicable if keySource is 'Microsoft.KeyVault'.
  final pulumi.Input<EncryptionIdentity?>? identity;

  /// The encryption keySource (provider). Possible values (case-insensitive):  Microsoft.NetApp, Microsoft.KeyVault
  final pulumi.Input<dynamic>? keySource;

  /// Properties provided by KeVault. Applicable if keySource is 'Microsoft.KeyVault'.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties;

  /// Creates a new [AccountEncryption].
  /// [identity] Identity used to authenticate to KeyVault. Applicable if keySource is 'Microsoft.KeyVault'.
  /// [keySource] The encryption keySource (provider). Possible values (case-insensitive):  Microsoft.NetApp, Microsoft.KeyVault
  /// [keyVaultProperties] Properties provided by KeVault. Applicable if keySource is 'Microsoft.KeyVault'.
  new({
    this.identity,
    pulumi.Input<dynamic>? keySource,
    this.keyVaultProperties,
  }) : keySource = keySource ?? pulumi.Input.fromValue('Microsoft.NetApp');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keySource': ?keySource,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EncryptionIdentity.fromMap,
      ),
      keySource: pulumi.decodeOptionalInput(map['keySource'], (value) => value),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
    );
  }
}
