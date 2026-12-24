// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference_response.dart';
import 'key_vault_secret_reference_response.dart';

/// Describes a Encryption Settings for a Disk
class const DiskEncryptionSettingsResponse({
  /// Specifies the location of the disk encryption key, which is a Key Vault Secret.
  final pulumi.Input<KeyVaultSecretReferenceResponse?>? diskEncryptionKey,

  /// Specifies whether disk encryption should be enabled on the virtual machine.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the location of the key encryption key in Key Vault.
  final pulumi.Input<KeyVaultKeyReferenceResponse?>? keyEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'enabled': ?enabled,
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultKeyReferenceResponse,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKey'],
        KeyVaultSecretReferenceResponse.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        KeyVaultKeyReferenceResponse.fromMap,
      ),
    );
  }
}
