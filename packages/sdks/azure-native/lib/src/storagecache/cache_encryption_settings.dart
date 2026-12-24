// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference.dart';

/// Cache encryption settings.
class const CacheEncryptionSettings({
  /// Specifies the location of the key encryption key in key vault.
  final pulumi.Input<KeyVaultKeyReference?>? keyEncryptionKey,

  /// Specifies whether the service will automatically rotate to the newest version of the key in the key vault.
  final pulumi.Input<bool?>? rotationToLatestKeyVersionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultKeyReference,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
      'rotationToLatestKeyVersionEnabled': ?rotationToLatestKeyVersionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        KeyVaultKeyReference.fromMap,
      ),
      rotationToLatestKeyVersionEnabled: pulumi.decodeOptionalInput(
        map['rotationToLatestKeyVersionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
