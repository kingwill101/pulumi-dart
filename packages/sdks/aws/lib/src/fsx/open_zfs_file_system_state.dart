// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_zfs_file_system_disk_iops_configuration.dart';
import 'open_zfs_file_system_read_cache_configuration.dart';
import 'open_zfs_file_system_root_volume_configuration.dart';

/// Input properties used for looking up and filtering OpenZfsFileSystem resources.
class const OpenZfsFileSystemState({
  /// ARN of the file system.
  final pulumi.Input<String?>? arn,

  /// Number of days to retain automatic backups. Setting this to 0 disables automatic backups. You can retain automatic backups for a maximum of 90 days.
  final pulumi.Input<int?>? automaticBackupRetentionDays,

  /// ID of the source backup to create the filesystem from.
  final pulumi.Input<String?>? backupId,

  /// Whether tags for the file system should be copied to backups. Default value is false.
  final pulumi.Input<bool?>? copyTagsToBackups,

  /// Whether tags for the file system should be copied to snapshots. Default value is false.
  final pulumi.Input<bool?>? copyTagsToVolumes,

  /// Recurring daily time, in the format HH:MM. HH is the zero-padded hour of the day (0-23), and MM is the zero-padded minute of the hour. For example, 05:00 specifies 5 AM daily. Requires `automaticBackupRetentionDays` to be set.
  final pulumi.Input<String?>? dailyAutomaticBackupStartTime,

  /// List of delete options, which at present supports only one value that specifies whether to delete all child volumes and snapshots when the file system is deleted. Valid values: `DELETE_CHILD_VOLUMES_AND_SNAPSHOTS`.
  final pulumi.Input<List<String>?>? deleteOptions,

  /// Filesystem deployment type. See the [AWS API documentation](https://docs.aws.amazon.com/fsx/latest/APIReference/API_CreateFileSystemOpenZFSConfiguration.html#FSx-Type-CreateFileSystemOpenZFSConfiguration-DeploymentType) for a list of valid values.
  final pulumi.Input<String?>? deploymentType,

  /// SSD IOPS configuration for the Amazon FSx for OpenZFS file system. See `diskIopsConfiguration` Block for details.
  final pulumi.Input<OpenZfsFileSystemDiskIopsConfiguration?>?
  diskIopsConfiguration,

  /// DNS name for the file system, e.g., `fs-12345678.fsx.us-west-2.amazonaws.com`
  final pulumi.Input<String?>? dnsName,

  /// IP address of the endpoint that is used to access data or to manage the file system.
  final pulumi.Input<String?>? endpointIpAddress,

  /// (Multi-AZ only) Specifies the IP address range in which the endpoints to access your file system will be created.
  final pulumi.Input<String?>? endpointIpAddressRange,

  /// Map of tags to apply to the file system's final backup.
  final pulumi.Input<Map<String, String>?>? finalBackupTags,

  /// ARN for the KMS Key to encrypt the file system at rest, Defaults to an AWS managed KMS Key.
  final pulumi.Input<String?>? kmsKeyId,

  /// Set of Elastic Network Interface identifiers from which the file system is accessible The first network interface returned is the primary network interface.
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// Network type. Valid values are `IPV4` and `DUAL`. Default value is `IPV4`.
  final pulumi.Input<String?>? networkType,

  /// AWS account identifier that created the file system.
  final pulumi.Input<String?>? ownerId,

  /// (Multi-AZ only) Required when `deploymentType` is set to `MULTI_AZ_1`. This specifies the subnet in which you want the preferred file server to be located.
  final pulumi.Input<String?>? preferredSubnetId,

  /// Configuration block for optional provisioned SSD read cache on file systems that use the Intelligent-Tiering storage class. Required when `storageType` is set to `INTELLIGENT_TIERING`. See `readCacheConfiguration` Block for details.
  final pulumi.Input<OpenZfsFileSystemReadCacheConfiguration?>?
  readCacheConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for the root volume of the file system. All other volumes are children or the root volume. See `rootVolumeConfiguration` Block for details.
  final pulumi.Input<OpenZfsFileSystemRootVolumeConfiguration?>?
  rootVolumeConfiguration,

  /// Identifier of the root volume, e.g., `fsvol-12345678`
  final pulumi.Input<String?>? rootVolumeId,

  /// (Multi-AZ only) Specifies the route tables in which Amazon FSx creates the rules for routing traffic to the correct file server. You should specify all VPC route tables associated with the subnets in which your clients are located. By default, Amazon FSx selects your VPC's default route table.
  final pulumi.Input<List<String>?>? routeTableIds,

  /// List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// When enabled, will skip the default final backup taken when the file system is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to `false`.
  final pulumi.Input<bool?>? skipFinalBackup,

  /// Storage capacity (GiB) of the file system. Valid values between `64` and `524288`. Required when `storageType` is set to `SSD`. Must not be set when `storageType` is set to `INTELLIGENT_TIERING`.
  final pulumi.Input<int?>? storageCapacity,

  /// Filesystem storage type. Valid values are `SSD` and `INTELLIGENT_TIERING`. `INTELLIGENT_TIERING` requires `deploymentType` to be `MULTI_AZ_1`.
  final pulumi.Input<String?>? storageType,

  /// List of IDs for the subnets that the file system will be accessible from.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Throughput (MB/s) of the file system. Valid values depend on `deploymentType`. Must be one of `64`, `128`, `256`, `512`, `1024`, `2048`, `3072`, `4096` for `SINGLE_AZ_1`. Must be one of `160`, `320`, `640`, `1280`, `2560`, `3840`, `5120`, `7680`, `10240` for `SINGLE_AZ_2`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? throughputCapacity,

  /// Identifier of the VPC for the file system.
  final pulumi.Input<String?>? vpcId,

  /// Preferred start time (in `d:HH:MM` format) to perform weekly maintenance, in the UTC time zone.
  final pulumi.Input<String?>? weeklyMaintenanceStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'automaticBackupRetentionDays': ?automaticBackupRetentionDays,
      'backupId': ?backupId,
      'copyTagsToBackups': ?copyTagsToBackups,
      'copyTagsToVolumes': ?copyTagsToVolumes,
      'dailyAutomaticBackupStartTime': ?dailyAutomaticBackupStartTime,
      'deleteOptions': ?deleteOptions,
      'deploymentType': ?deploymentType,
      'diskIopsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenZfsFileSystemDiskIopsConfiguration,
            Map<String, dynamic>
          >(diskIopsConfiguration, (value) => value.toMap()),
      'dnsName': ?dnsName,
      'endpointIpAddress': ?endpointIpAddress,
      'endpointIpAddressRange': ?endpointIpAddressRange,
      'finalBackupTags': ?finalBackupTags,
      'kmsKeyId': ?kmsKeyId,
      'networkInterfaceIds': ?networkInterfaceIds,
      'networkType': ?networkType,
      'ownerId': ?ownerId,
      'preferredSubnetId': ?preferredSubnetId,
      'readCacheConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenZfsFileSystemReadCacheConfiguration,
            Map<String, dynamic>
          >(readCacheConfiguration, (value) => value.toMap()),
      'region': ?region,
      'rootVolumeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenZfsFileSystemRootVolumeConfiguration,
            Map<String, dynamic>
          >(rootVolumeConfiguration, (value) => value.toMap()),
      'rootVolumeId': ?rootVolumeId,
      'routeTableIds': ?routeTableIds,
      'securityGroupIds': ?securityGroupIds,
      'skipFinalBackup': ?skipFinalBackup,
      'storageCapacity': ?storageCapacity,
      'storageType': ?storageType,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'throughputCapacity': ?throughputCapacity,
      'vpcId': ?vpcId,
      'weeklyMaintenanceStartTime': ?weeklyMaintenanceStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      automaticBackupRetentionDays: pulumi.decodeOptionalInput(
        map['automaticBackupRetentionDays'],
        pulumi.decodeInt,
      ),
      backupId: pulumi.decodeOptionalInput(
        map['backupId'],
        pulumi.decodeString,
      ),
      copyTagsToBackups: pulumi.decodeOptionalInput(
        map['copyTagsToBackups'],
        pulumi.decodeBool,
      ),
      copyTagsToVolumes: pulumi.decodeOptionalInput(
        map['copyTagsToVolumes'],
        pulumi.decodeBool,
      ),
      dailyAutomaticBackupStartTime: pulumi.decodeOptionalInput(
        map['dailyAutomaticBackupStartTime'],
        pulumi.decodeString,
      ),
      deleteOptions: pulumi.decodeOptionalInput(
        map['deleteOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deploymentType: pulumi.decodeOptionalInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      diskIopsConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskIopsConfiguration'],
        OpenZfsFileSystemDiskIopsConfiguration.fromMap,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      endpointIpAddress: pulumi.decodeOptionalInput(
        map['endpointIpAddress'],
        pulumi.decodeString,
      ),
      endpointIpAddressRange: pulumi.decodeOptionalInput(
        map['endpointIpAddressRange'],
        pulumi.decodeString,
      ),
      finalBackupTags: pulumi.decodeOptionalInput(
        map['finalBackupTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      networkInterfaceIds: pulumi.decodeOptionalInput(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      preferredSubnetId: pulumi.decodeOptionalInput(
        map['preferredSubnetId'],
        pulumi.decodeString,
      ),
      readCacheConfiguration: pulumi.decodeOptionalObjectInput(
        map['readCacheConfiguration'],
        OpenZfsFileSystemReadCacheConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootVolumeConfiguration: pulumi.decodeOptionalObjectInput(
        map['rootVolumeConfiguration'],
        OpenZfsFileSystemRootVolumeConfiguration.fromMap,
      ),
      rootVolumeId: pulumi.decodeOptionalInput(
        map['rootVolumeId'],
        pulumi.decodeString,
      ),
      routeTableIds: pulumi.decodeOptionalInput(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skipFinalBackup: pulumi.decodeOptionalInput(
        map['skipFinalBackup'],
        pulumi.decodeBool,
      ),
      storageCapacity: pulumi.decodeOptionalInput(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputCapacity: pulumi.decodeOptionalInput(
        map['throughputCapacity'],
        pulumi.decodeInt,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      weeklyMaintenanceStartTime: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
