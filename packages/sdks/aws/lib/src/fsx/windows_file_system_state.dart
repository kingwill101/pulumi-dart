// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_file_system_audit_log_configuration.dart';
import 'windows_file_system_disk_iops_configuration.dart';
import 'windows_file_system_self_managed_active_directory.dart';

/// Input properties used for looking up and filtering WindowsFileSystem resources.
class const WindowsFileSystemState({
  /// ID for an existing Microsoft Active Directory instance that the file system should join when it's created. Cannot be specified with `selfManagedActiveDirectory`.
  final pulumi.Input<String?>? activeDirectoryId,

  /// Array DNS alias names that you want to associate with the Amazon FSx file system.  For more information, see [Working with DNS Aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html)
  final pulumi.Input<List<String>?>? aliases,

  /// ARN of the file system.
  final pulumi.Input<String?>? arn,

  /// Configuration that Amazon FSx for Windows File Server uses to audit and log user accesses of files, folders, and file shares on the Amazon FSx for Windows File Server file system. See `auditLogConfiguration` Block for details.
  final pulumi.Input<WindowsFileSystemAuditLogConfiguration?>?
  auditLogConfiguration,

  /// Number of days to retain automatic backups. Minimum of `0` and maximum of `90`. Defaults to `7`. Set to `0` to disable.
  final pulumi.Input<int?>? automaticBackupRetentionDays,

  /// ID of the source backup to create the filesystem from.
  final pulumi.Input<String?>? backupId,

  /// Whether to copy tags on the file system to backups. Defaults to `false`.
  final pulumi.Input<bool?>? copyTagsToBackups,

  /// Preferred time (in `HH:MM` format) to take daily automatic backups, in the UTC time zone.
  final pulumi.Input<String?>? dailyAutomaticBackupStartTime,

  /// File system deployment type. Valid values are `MULTI_AZ_1`, `SINGLE_AZ_1` and `SINGLE_AZ_2`. Default value is `SINGLE_AZ_1`.
  final pulumi.Input<String?>? deploymentType,

  /// SSD IOPS configuration for the Amazon FSx for Windows File Server file system. See `diskIopsConfiguration` Block for details.
  final pulumi.Input<WindowsFileSystemDiskIopsConfiguration?>?
  diskIopsConfiguration,

  /// DNS name for the file system, e.g., `fs-12345678.corp.example.com` (domain name matching the Active Directory domain name)
  final pulumi.Input<String?>? dnsName,

  /// Map of tags to apply to the file system's final backup.
  final pulumi.Input<Map<String, String>?>? finalBackupTags,

  /// ARN for the KMS Key to encrypt the file system at rest. Defaults to an AWS managed KMS Key.
  final pulumi.Input<String?>? kmsKeyId,

  /// Set of Elastic Network Interface identifiers from which the file system is accessible.
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// Network type. Valid values are `IPV4` and `DUAL`. Default value is `IPV4`.
  final pulumi.Input<String?>? networkType,

  /// AWS account identifier that created the file system.
  final pulumi.Input<String?>? ownerId,

  /// IP address of the primary, or preferred, file server.
  final pulumi.Input<String?>? preferredFileServerIp,

  /// Subnet in which you want the preferred file server to be located. Required for when deployment type is `MULTI_AZ_1`.
  final pulumi.Input<String?>? preferredSubnetId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// For `MULTI_AZ_1` deployment types, use this endpoint when performing administrative tasks on the file system using Amazon FSx Remote PowerShell. For `SINGLE_AZ_1` deployment types, this is the DNS name of the file system.
  final pulumi.Input<String?>? remoteAdministrationEndpoint,

  /// List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Configuration block that Amazon FSx uses to join the Windows File Server instance to your self-managed (including on-premises) Microsoft Active Directory (AD) directory. Cannot be specified with `activeDirectoryId`. See `selfManagedActiveDirectory` Block for details.
  final pulumi.Input<WindowsFileSystemSelfManagedActiveDirectory?>?
  selfManagedActiveDirectory,

  /// When enabled, will skip the default final backup taken when the file system is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to `false`.
  final pulumi.Input<bool?>? skipFinalBackup,

  /// Storage capacity (GiB) of the file system. Minimum of 32 and maximum of 65536. If the storage type is set to `HDD` the minimum value is 2000. Required when not creating filesystem for a backup.
  final pulumi.Input<int?>? storageCapacity,

  /// Storage type. Valid values are `SSD` and `HDD`. `HDD` is supported on `SINGLE_AZ_2` and `MULTI_AZ_1` Windows file system deployment types. Default value is `SSD`.
  final pulumi.Input<String?>? storageType,

  /// List of IDs for the subnets that the file system will be accessible from. To specify more than a single subnet set `deploymentType` to `MULTI_AZ_1`.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Throughput (megabytes per second) of the file system. For valid values, refer to the [AWS documentation](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/performance.html).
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
      'activeDirectoryId': ?activeDirectoryId,
      'aliases': ?aliases,
      'arn': ?arn,
      'auditLogConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFileSystemAuditLogConfiguration,
            Map<String, dynamic>
          >(auditLogConfiguration, (value) => value.toMap()),
      'automaticBackupRetentionDays': ?automaticBackupRetentionDays,
      'backupId': ?backupId,
      'copyTagsToBackups': ?copyTagsToBackups,
      'dailyAutomaticBackupStartTime': ?dailyAutomaticBackupStartTime,
      'deploymentType': ?deploymentType,
      'diskIopsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFileSystemDiskIopsConfiguration,
            Map<String, dynamic>
          >(diskIopsConfiguration, (value) => value.toMap()),
      'dnsName': ?dnsName,
      'finalBackupTags': ?finalBackupTags,
      'kmsKeyId': ?kmsKeyId,
      'networkInterfaceIds': ?networkInterfaceIds,
      'networkType': ?networkType,
      'ownerId': ?ownerId,
      'preferredFileServerIp': ?preferredFileServerIp,
      'preferredSubnetId': ?preferredSubnetId,
      'region': ?region,
      'remoteAdministrationEndpoint': ?remoteAdministrationEndpoint,
      'securityGroupIds': ?securityGroupIds,
      'selfManagedActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFileSystemSelfManagedActiveDirectory,
            Map<String, dynamic>
          >(selfManagedActiveDirectory, (value) => value.toMap()),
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
      activeDirectoryId: pulumi.decodeOptionalInput(
        map['activeDirectoryId'],
        pulumi.decodeString,
      ),
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      auditLogConfiguration: pulumi.decodeOptionalObjectInput(
        map['auditLogConfiguration'],
        WindowsFileSystemAuditLogConfiguration.fromMap,
      ),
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
      dailyAutomaticBackupStartTime: pulumi.decodeOptionalInput(
        map['dailyAutomaticBackupStartTime'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptionalInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      diskIopsConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskIopsConfiguration'],
        WindowsFileSystemDiskIopsConfiguration.fromMap,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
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
      preferredFileServerIp: pulumi.decodeOptionalInput(
        map['preferredFileServerIp'],
        pulumi.decodeString,
      ),
      preferredSubnetId: pulumi.decodeOptionalInput(
        map['preferredSubnetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteAdministrationEndpoint: pulumi.decodeOptionalInput(
        map['remoteAdministrationEndpoint'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selfManagedActiveDirectory: pulumi.decodeOptionalObjectInput(
        map['selfManagedActiveDirectory'],
        WindowsFileSystemSelfManagedActiveDirectory.fromMap,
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
