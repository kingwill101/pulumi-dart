// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_and_key_reference.dart';
import 'key_vault_and_secret_reference.dart';

/// Encryption settings for one disk volume.
class const EncryptionSettingsElement({
  /// Key Vault Secret Url and vault id of the disk encryption key
  final pulumi.Input<KeyVaultAndSecretReference?>? diskEncryptionKey,

  /// Key Vault Key Url and vault id of the key encryption key. KeyEncryptionKey is optional and when provided is used to unwrap the disk encryption key.
  final pulumi.Input<KeyVaultAndKeyReference?>? keyEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultAndSecretReference,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultAndKeyReference,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKey'],
        KeyVaultAndSecretReference.fromMap,
      ),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        KeyVaultAndKeyReference.fromMap,
      ),
    );
  }
}
