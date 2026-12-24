// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_zfs_file_system_root_volume_configuration_nfs_exports.dart';
import 'open_zfs_file_system_root_volume_configuration_user_and_group_quota.dart';

class const OpenZfsFileSystemRootVolumeConfiguration({
  /// Whether tags for the file system should be copied to snapshots. Default value is false.
  final pulumi.Input<bool?>? copyTagsToSnapshots,

  /// Method used to compress the data on the volume. Valid values are `LZ4`, `NONE` or `ZSTD`. Child volumes that don't specify compression option will inherit from parent volume. This option on file system applies to the root volume.
  final pulumi.Input<String?>? dataCompressionType,

  /// NFS export configuration for the root volume. Exactly 1 item. See `nfsExports` Block for details.
  final pulumi.Input<OpenZfsFileSystemRootVolumeConfigurationNfsExports?>?
  nfsExports,

  /// specifies whether the volume is read-only. Default is false.
  final pulumi.Input<bool?>? readOnly,

  /// Record size of an OpenZFS root volume, in kibibytes (KiB). Valid values are `4`, `8`, `16`, `32`, `64`, `128`, `256`, `512`, or `1024` KiB. Default is `128` KiB.
  final pulumi.Input<int?>? recordSizeKib,

  /// Specify how much storage users or groups can use on the volume. Maximum of 100 items. See `userAndGroupQuotas` Block for details.
  final pulumi.Input<
    List<OpenZfsFileSystemRootVolumeConfigurationUserAndGroupQuota>?
  >?
  userAndGroupQuotas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyTagsToSnapshots': ?copyTagsToSnapshots,
      'dataCompressionType': ?dataCompressionType,
      'nfsExports':
          ?pulumi.Input.mapOptionalInputValue<
            OpenZfsFileSystemRootVolumeConfigurationNfsExports,
            Map<String, dynamic>
          >(nfsExports, (value) => value.toMap()),
      'readOnly': ?readOnly,
      'recordSizeKib': ?recordSizeKib,
      'userAndGroupQuotas':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenZfsFileSystemRootVolumeConfigurationUserAndGroupQuota>,
            List<Map<String, dynamic>>
          >(
            userAndGroupQuotas,
            (value) =>
                pulumi.Input.encodeList<
                  OpenZfsFileSystemRootVolumeConfigurationUserAndGroupQuota,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyTagsToSnapshots: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshots'],
        pulumi.decodeBool,
      ),
      dataCompressionType: pulumi.decodeOptionalInput(
        map['dataCompressionType'],
        pulumi.decodeString,
      ),
      nfsExports: pulumi.decodeOptionalObjectInput(
        map['nfsExports'],
        OpenZfsFileSystemRootVolumeConfigurationNfsExports.fromMap,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      recordSizeKib: pulumi.decodeOptionalInput(
        map['recordSizeKib'],
        pulumi.decodeInt,
      ),
      userAndGroupQuotas: pulumi.decodeOptionalInput(
        map['userAndGroupQuotas'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenZfsFileSystemRootVolumeConfigurationUserAndGroupQuota.fromMap,
        ),
      ),
    );
  }
}
