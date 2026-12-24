// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_zfs_volume_nfs_exports.dart';
import 'open_zfs_volume_origin_snapshot.dart';
import 'open_zfs_volume_user_and_group_quota.dart';

/// Input properties used for looking up and filtering OpenZfsVolume resources.
class const OpenZfsVolumeState({
  /// ARN of the file system.
  final pulumi.Input<String?>? arn,

  /// Whether tags for the file system should be copied to snapshots. Default is false.
  final pulumi.Input<bool?>? copyTagsToSnapshots,

  /// Method used to compress the data on the volume. Valid values are `NONE`, `ZSTD`, or `LZ4`. Child volumes that don't specify compression option will inherit from parent volume. This option on file system applies to the root volume.
  final pulumi.Input<String?>? dataCompressionType,

  /// Whether to delete all child volumes and snapshots. Valid values: `DELETE_CHILD_VOLUMES_AND_SNAPSHOTS`. This configuration must be applied separately before attempting to delete the resource to have the desired behavior..
  final pulumi.Input<String?>? deleteVolumeOptions,

  /// Name of the volume. You can use a maximum of 203 alphanumeric characters, plus the underscore (_) special character.
  final pulumi.Input<String?>? name,

  /// NFS export configuration for the root volume. Exactly 1 item. See `nfsExports` Block Below for details.
  final pulumi.Input<OpenZfsVolumeNfsExports?>? nfsExports,

  /// Configuration to use when creating the OpenZFS volume. See `originSnapshot` Block below for details.
  final pulumi.Input<OpenZfsVolumeOriginSnapshot?>? originSnapshot,

  /// Volume ID of the volume that will be the parent volume for the volume being created, this could be the root volume created from the `aws.fsx.OpenZfsFileSystem` resource with the `rootVolumeId` or the `id` property of another `aws.fsx.OpenZfsVolume`.
  final pulumi.Input<String?>? parentVolumeId,

  /// Whether the volume is read-only. Default is false.
  final pulumi.Input<bool?>? readOnly,

  /// Record size of an OpenZFS volume, in kibibytes (KiB). Valid values are `4`, `8`, `16`, `32`, `64`, `128`, `256`, `512`, or `1024` KiB. Default is `128` KiB.
  final pulumi.Input<int?>? recordSizeKib,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Maximum amount of storage in gibibytes (GiB) that the volume can use from its parent.
  final pulumi.Input<int?>? storageCapacityQuotaGib,

  /// Amount of storage in gibibytes (GiB) to reserve from the parent volume.
  final pulumi.Input<int?>? storageCapacityReservationGib,

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Specify how much storage users or groups can use on the volume. Maximum number of items defined by [FSx for OpenZFS Resource quota](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/limits.html#limits-openzfs-resources-file-system). See `userAndGroupQuotas` Block Below.
  final pulumi.Input<List<OpenZfsVolumeUserAndGroupQuota>?>? userAndGroupQuotas,

  /// Volume type. Default is `OPENZFS`.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'copyTagsToSnapshots': ?copyTagsToSnapshots,
      'dataCompressionType': ?dataCompressionType,
      'deleteVolumeOptions': ?deleteVolumeOptions,
      'name': ?name,
      'nfsExports':
          ?pulumi.Input.mapOptionalInputValue<
            OpenZfsVolumeNfsExports,
            Map<String, dynamic>
          >(nfsExports, (value) => value.toMap()),
      'originSnapshot':
          ?pulumi.Input.mapOptionalInputValue<
            OpenZfsVolumeOriginSnapshot,
            Map<String, dynamic>
          >(originSnapshot, (value) => value.toMap()),
      'parentVolumeId': ?parentVolumeId,
      'readOnly': ?readOnly,
      'recordSizeKib': ?recordSizeKib,
      'region': ?region,
      'storageCapacityQuotaGib': ?storageCapacityQuotaGib,
      'storageCapacityReservationGib': ?storageCapacityReservationGib,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userAndGroupQuotas':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenZfsVolumeUserAndGroupQuota>,
            List<Map<String, dynamic>>
          >(
            userAndGroupQuotas,
            (value) =>
                pulumi.Input.encodeList<
                  OpenZfsVolumeUserAndGroupQuota,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      copyTagsToSnapshots: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshots'],
        pulumi.decodeBool,
      ),
      dataCompressionType: pulumi.decodeOptionalInput(
        map['dataCompressionType'],
        pulumi.decodeString,
      ),
      deleteVolumeOptions: pulumi.decodeOptionalInput(
        map['deleteVolumeOptions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfsExports: pulumi.decodeOptionalObjectInput(
        map['nfsExports'],
        OpenZfsVolumeNfsExports.fromMap,
      ),
      originSnapshot: pulumi.decodeOptionalObjectInput(
        map['originSnapshot'],
        OpenZfsVolumeOriginSnapshot.fromMap,
      ),
      parentVolumeId: pulumi.decodeOptionalInput(
        map['parentVolumeId'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      recordSizeKib: pulumi.decodeOptionalInput(
        map['recordSizeKib'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageCapacityQuotaGib: pulumi.decodeOptionalInput(
        map['storageCapacityQuotaGib'],
        pulumi.decodeInt,
      ),
      storageCapacityReservationGib: pulumi.decodeOptionalInput(
        map['storageCapacityReservationGib'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userAndGroupQuotas: pulumi.decodeOptionalInput(
        map['userAndGroupQuotas'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenZfsVolumeUserAndGroupQuota.fromMap,
        ),
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
