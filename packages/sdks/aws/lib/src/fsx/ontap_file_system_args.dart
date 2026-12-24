// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_file_system_disk_iops_configuration.dart';

/// {@template pulumi_fsx_ontap_file_system_ontap_file_system_args_doc}
/// The set of arguments for OntapFileSystem.
/// {@endtemplate}
/// {@macro pulumi_fsx_ontap_file_system_ontap_file_system_args_doc}
class const OntapFileSystemArgs({
  /// Number of days to retain automatic backups. Setting this to 0 disables automatic backups. You can retain automatic backups for a maximum of 90 days.
  final pulumi.Input<int?>? automaticBackupRetentionDays,

  /// Recurring daily time, in the format HH:MM. HH is the zero-padded hour of the day (0-23), and MM is the zero-padded minute of the hour. For example, 05:00 specifies 5 AM daily. Requires `automaticBackupRetentionDays` to be set.
  final pulumi.Input<String?>? dailyAutomaticBackupStartTime,

  /// Filesystem deployment type. Supports `MULTI_AZ_1`, `MULTI_AZ_2`, `SINGLE_AZ_1`, and `SINGLE_AZ_2`.
  required final pulumi.Input<String> deploymentType,

  /// SSD IOPS configuration for the Amazon FSx for NetApp ONTAP file system. See `diskIopsConfiguration` below.
  final pulumi.Input<OntapFileSystemDiskIopsConfiguration?>?
  diskIopsConfiguration,

  /// IP address range in which the endpoints to access your file system will be created. By default, Amazon FSx selects an unused IP address range for you from the 198.19.\* range. Note that the 198.19.\* range is also used by AWS services such as WorkSpaces and AppStream 2.0 for their [management network interfaces](https://docs.aws.amazon.com/appstream2/latest/developerguide/management_ports.html).
  final pulumi.Input<String?>? endpointIpAddressRange,

  /// ONTAP administrative password for the fsxadmin user that you can use to administer your file system using the ONTAP CLI and REST API.
  final pulumi.Input<String?>? fsxAdminPassword,

  /// Number of haPairs to deploy for the file system. Valid value is 1 for `SINGLE_AZ_1` or `MULTI_AZ_1` and `MULTI_AZ_2`. Valid values are 1 through 12 for `SINGLE_AZ_2`.
  final pulumi.Input<int?>? haPairs,

  /// ARN for the KMS Key to encrypt the file system at rest, Defaults to an AWS managed KMS Key.
  final pulumi.Input<String?>? kmsKeyId,

  /// Network type. Valid values are `IPV4` and `DUAL`. Default value is `IPV4`.
  final pulumi.Input<String?>? networkType,

  /// ID for a subnet. A subnet is a range of IP addresses in your VPC.
  required final pulumi.Input<String> preferredSubnetId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// VPC route tables in which your file system's endpoints will be created. You should specify all VPC route tables associated with the subnets in which your clients are located. By default, Amazon FSx selects your VPC's default route table.
  final pulumi.Input<List<String>?>? routeTableIds,

  /// List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Storage capacity (GiB) of the file system. Valid values between `1024` and `196608` for file systems with deploymentType `SINGLE_AZ_1` and `MULTI_AZ_1`. Valid values are between `1024` and `524288` for `MULTI_AZ_2`. Valid values between `1024` (`1024` per ha pair) and `1048576` for file systems with deploymentType `SINGLE_AZ_2`. For `SINGLE_AZ_2`, the `1048576` (1PB) maximum is only supported when using 2 or more ha_pairs, the maximum is `524288` (512TB) when using 1 ha_pair.
  required final pulumi.Input<int> storageCapacity,

  /// Filesystem storage type. Defaults to `SSD`.
  final pulumi.Input<String?>? storageType,

  /// List of IDs for the subnets that the file system will be accessible from. Up to 2 subnets can be provided.
  required final pulumi.Input<List<String>> subnetIds,

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Sets the throughput capacity (in MBps) for the file system that you're creating. Valid values are `128`, `256`, `512`, `1024`, `2048`, and `4096`. This parameter is only supported when not using the haPairs parameter. Either throughputCapacity or throughputCapacityPerHaPair must be specified.
  final pulumi.Input<int?>? throughputCapacity,

  /// Sets the per-HA-pair throughput capacity (in MBps) for the file system that you're creating, as opposed to `throughputCapacity` which specifies the total throughput capacity for the file system. Valid value for `MULTI_AZ_1` and `SINGLE_AZ_1` are `128`, `256`, `512`, `1024`, `2048`, and `4096`. Valid values for deployment type `MULTI_AZ_2` and `SINGLE_AZ_2` are `384`,`768`,`1536`,`3072`,`6144` where `haPairs` is `1`. Valid values for deployment type `SINGLE_AZ_2` are `1536`, `3072`, and `6144` where `haPairs` is greater than 1. This parameter is only supported when specifying the haPairs parameter. Either throughputCapacity or throughputCapacityPerHaPair must be specified.
  final pulumi.Input<int?>? throughputCapacityPerHaPair,

  /// Preferred start time (in `d:HH:MM` format) to perform weekly maintenance, in the UTC time zone.
  final pulumi.Input<String?>? weeklyMaintenanceStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticBackupRetentionDays': ?automaticBackupRetentionDays,
      'dailyAutomaticBackupStartTime': ?dailyAutomaticBackupStartTime,
      'deploymentType': deploymentType,
      'diskIopsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OntapFileSystemDiskIopsConfiguration,
            Map<String, dynamic>
          >(diskIopsConfiguration, (value) => value.toMap()),
      'endpointIpAddressRange': ?endpointIpAddressRange,
      'fsxAdminPassword': ?fsxAdminPassword,
      'haPairs': ?haPairs,
      'kmsKeyId': ?kmsKeyId,
      'networkType': ?networkType,
      'preferredSubnetId': preferredSubnetId,
      'region': ?region,
      'routeTableIds': ?routeTableIds,
      'securityGroupIds': ?securityGroupIds,
      'storageCapacity': storageCapacity,
      'storageType': ?storageType,
      'subnetIds': subnetIds,
      'tags': ?tags,
      'throughputCapacity': ?throughputCapacity,
      'throughputCapacityPerHaPair': ?throughputCapacityPerHaPair,
      'weeklyMaintenanceStartTime': ?weeklyMaintenanceStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticBackupRetentionDays: pulumi.decodeOptionalInput(
        map['automaticBackupRetentionDays'],
        pulumi.decodeInt,
      ),
      dailyAutomaticBackupStartTime: pulumi.decodeOptionalInput(
        map['dailyAutomaticBackupStartTime'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      diskIopsConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskIopsConfiguration'],
        OntapFileSystemDiskIopsConfiguration.fromMap,
      ),
      endpointIpAddressRange: pulumi.decodeOptionalInput(
        map['endpointIpAddressRange'],
        pulumi.decodeString,
      ),
      fsxAdminPassword: pulumi.decodeOptionalInput(
        map['fsxAdminPassword'],
        pulumi.decodeString,
      ),
      haPairs: pulumi.decodeOptionalInput(map['haPairs'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      preferredSubnetId: pulumi.decodeInput(
        map['preferredSubnetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeTableIds: pulumi.decodeOptionalInput(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageCapacity: pulumi.decodeInput(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputCapacity: pulumi.decodeOptionalInput(
        map['throughputCapacity'],
        pulumi.decodeInt,
      ),
      throughputCapacityPerHaPair: pulumi.decodeOptionalInput(
        map['throughputCapacityPerHaPair'],
        pulumi.decodeInt,
      ),
      weeklyMaintenanceStartTime: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
