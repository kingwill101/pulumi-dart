// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_disks_disk_encryption_setting_disk_encryption_key.dart';
import 'get_managed_disks_disk_encryption_setting_key_encryption_key.dart';

class const GetManagedDisksDiskEncryptionSetting({
  /// A `diskEncryptionKey` block as defined above.
  required final pulumi.Input<
    List<GetManagedDisksDiskEncryptionSettingDiskEncryptionKey>
  >
  diskEncryptionKeys,
  required final pulumi.Input<bool> enabled,

  /// A `keyEncryptionKey` block as defined below.
  required final pulumi.Input<
    List<GetManagedDisksDiskEncryptionSettingKeyEncryptionKey>
  >
  keyEncryptionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKeys':
          pulumi.Input.mapInputValue<
            List<GetManagedDisksDiskEncryptionSettingDiskEncryptionKey>,
            List<Map<String, dynamic>>
          >(
            diskEncryptionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDisksDiskEncryptionSettingDiskEncryptionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'keyEncryptionKeys':
          pulumi.Input.mapInputValue<
            List<GetManagedDisksDiskEncryptionSettingKeyEncryptionKey>,
            List<Map<String, dynamic>>
          >(
            keyEncryptionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDisksDiskEncryptionSettingKeyEncryptionKey,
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
          GetManagedDisksDiskEncryptionSettingDiskEncryptionKey.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      keyEncryptionKeys: pulumi.decodeInput(
        map['keyEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDisksDiskEncryptionSettingKeyEncryptionKey.fromMap,
        ),
      ),
    );
  }
}
