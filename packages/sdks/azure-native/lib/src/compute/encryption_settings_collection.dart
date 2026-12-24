// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_settings_element.dart';

/// Encryption settings for disk or snapshot
class const EncryptionSettingsCollection({
  /// Set this flag to true and provide DiskEncryptionKey and optional KeyEncryptionKey to enable encryption. Set this flag to false and remove DiskEncryptionKey and KeyEncryptionKey to disable encryption. If EncryptionSettings is null in the request object, the existing settings remain unchanged.
  required final pulumi.Input<bool> enabled,

  /// A collection of encryption settings, one for each disk volume.
  final pulumi.Input<List<EncryptionSettingsElement>?>? encryptionSettings,

  /// Describes what type of encryption is used for the disks. Once this field is set, it cannot be overwritten. '1.0' corresponds to Azure Disk Encryption with AAD app.'1.1' corresponds to Azure Disk Encryption.
  final pulumi.Input<String?>? encryptionSettingsVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<EncryptionSettingsElement>,
            List<Map<String, dynamic>>
          >(
            encryptionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  EncryptionSettingsElement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionSettingsVersion': ?encryptionSettingsVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionSettings: pulumi.decodeOptionalInput(
        map['encryptionSettings'],
        (value) =>
            pulumi.decodeObjectList(value, EncryptionSettingsElement.fromMap),
      ),
      encryptionSettingsVersion: pulumi.decodeOptionalInput(
        map['encryptionSettingsVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
