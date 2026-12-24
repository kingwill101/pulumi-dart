// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_encryption_settings_disk_encryption_key.dart';
import 'managed_disk_encryption_settings_key_encryption_key.dart';

class const ManagedDiskEncryptionSettings({
  /// A `diskEncryptionKey` block as defined above.
  required final pulumi.Input<ManagedDiskEncryptionSettingsDiskEncryptionKey>
  diskEncryptionKey,

  /// A `keyEncryptionKey` block as defined below.
  final pulumi.Input<ManagedDiskEncryptionSettingsKeyEncryptionKey?>?
  keyEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKey':
          pulumi.Input.mapInputValue<
            ManagedDiskEncryptionSettingsDiskEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskEncryptionSettingsKeyEncryptionKey,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKey: pulumi.decodeObjectInput(
        map['diskEncryptionKey'],
        ManagedDiskEncryptionSettingsDiskEncryptionKey.fromMap,
      ),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        ManagedDiskEncryptionSettingsKeyEncryptionKey.fromMap,
      ),
    );
  }
}
