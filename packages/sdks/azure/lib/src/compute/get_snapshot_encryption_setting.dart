// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_encryption_setting_disk_encryption_key.dart';
import 'get_snapshot_encryption_setting_key_encryption_key.dart';

class const GetSnapshotEncryptionSetting({
  required final pulumi.Input<
    List<GetSnapshotEncryptionSettingDiskEncryptionKey>
  >
  diskEncryptionKeys,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<
    List<GetSnapshotEncryptionSettingKeyEncryptionKey>
  >
  keyEncryptionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKeys':
          pulumi.Input.mapInputValue<
            List<GetSnapshotEncryptionSettingDiskEncryptionKey>,
            List<Map<String, dynamic>>
          >(
            diskEncryptionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetSnapshotEncryptionSettingDiskEncryptionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'keyEncryptionKeys':
          pulumi.Input.mapInputValue<
            List<GetSnapshotEncryptionSettingKeyEncryptionKey>,
            List<Map<String, dynamic>>
          >(
            keyEncryptionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetSnapshotEncryptionSettingKeyEncryptionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKeys: pulumi.decodeInput(
        map['diskEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotEncryptionSettingDiskEncryptionKey.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      keyEncryptionKeys: pulumi.decodeInput(
        map['keyEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotEncryptionSettingKeyEncryptionKey.fromMap,
        ),
      ),
    );
  }
}
