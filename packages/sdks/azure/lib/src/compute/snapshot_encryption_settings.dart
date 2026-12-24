// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_encryption_settings_disk_encryption_key.dart';
import 'snapshot_encryption_settings_key_encryption_key.dart';

class const SnapshotEncryptionSettings({
  /// A `diskEncryptionKey` block as defined below.
  required final pulumi.Input<SnapshotEncryptionSettingsDiskEncryptionKey>
  diskEncryptionKey,

  /// A `keyEncryptionKey` block as defined below.
  final pulumi.Input<SnapshotEncryptionSettingsKeyEncryptionKey?>?
  keyEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKey':
          pulumi.Input.mapInputValue<
            SnapshotEncryptionSettingsDiskEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotEncryptionSettingsKeyEncryptionKey,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKey: pulumi.decodeObjectInput(
        map['diskEncryptionKey'],
        SnapshotEncryptionSettingsDiskEncryptionKey.fromMap,
      ),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        SnapshotEncryptionSettingsKeyEncryptionKey.fromMap,
      ),
    );
  }
}
