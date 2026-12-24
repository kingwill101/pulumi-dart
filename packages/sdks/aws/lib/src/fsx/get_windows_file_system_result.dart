// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_file_system_audit_log_configuration.dart';
import 'get_windows_file_system_disk_iops_configuration.dart';

/// Result data returned by getWindowsFileSystem.
class const GetWindowsFileSystemResult({
  /// ID for Microsoft Active Directory instance that the file system is joined to.
  final String? activeDirectoryId,

  /// Set of DNS alias names associated with the Amazon FSx file system.
  final List<String>? aliases,

  /// ARN of the file system.
  final String? arn,

  /// Configuration that Amazon FSx for Windows File Server uses to audit and log user accesses of files, folders, and file shares on the Amazon FSx for Windows File Server file system.
  final List<GetWindowsFileSystemAuditLogConfiguration>? auditLogConfigurations,

  /// Number of days to retain automatic backups.
  final int? automaticBackupRetentionDays,

  /// Identifier of the source backup used to create the file system.
  final String? backupId,

  /// Whether tags on the file system are copied to backups.
  final bool? copyTagsToBackups,

  /// Preferred time (in `HH:MM` format) to take daily automatic backups, in the UTC time zone.
  final String? dailyAutomaticBackupStartTime,

  /// File system deployment type.
  final String? deploymentType,

  /// SSD IOPS configuration for the file system.
  final List<GetWindowsFileSystemDiskIopsConfiguration>? diskIopsConfigurations,

  /// DNS name for the file system (e.g. `fs-12345678.corp.example.com`).
  final String? dnsName,
  final String? id,

  /// ARN for the KMS Key to encrypt the file system at rest.
  final String? kmsKeyId,

  /// Set of network interface identifiers for the file system.
  final List<String>? networkInterfaceIds,

  /// Network type (`IPV4` or `DUAL`).
  final String? networkType,

  /// AWS account identifier that created the file system.
  final String? ownerId,

  /// IP address of the primary, or preferred, file server.
  final String? preferredFileServerIp,

  /// Subnet in which the preferred file server is located.
  final String? preferredSubnetId,
  final String? region,

  /// Set of security group identifiers associated with the file system.
  final List<String>? securityGroupIds,

  /// Whether a final backup is skipped when the file system is deleted.
  final bool? skipFinalBackup,

  /// Storage capacity of the file system in gibibytes (GiB).
  final int? storageCapacity,

  /// Type of storage the file system is using. If set to `SSD`, the file system uses solid state drive storage. If set to `HDD`, the file system uses hard disk drive storage.
  final String? storageType,

  /// IDs of the subnets that the file system is accessible from.
  final List<String>? subnetIds,

  /// Tags to associate with the file system.
  final Map<String, String>? tags,

  /// Throughput (megabytes per second) of the file system in power of 2 increments. Minimum of `8` and maximum of `2048`.
  final int? throughputCapacity,

  /// ID of the primary VPC for the file system.
  final String? vpcId,

  /// Preferred start time (in `d:HH:MM` format) to perform weekly maintenance, in the UTC time zone.
  final String? weeklyMaintenanceStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryId': ?activeDirectoryId,
      'aliases': ?aliases,
      'arn': ?arn,
      'auditLogConfigurations': ?switch (auditLogConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsFileSystemAuditLogConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'automaticBackupRetentionDays': ?automaticBackupRetentionDays,
      'backupId': ?backupId,
      'copyTagsToBackups': ?copyTagsToBackups,
      'dailyAutomaticBackupStartTime': ?dailyAutomaticBackupStartTime,
      'deploymentType': ?deploymentType,
      'diskIopsConfigurations': ?switch (diskIopsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWindowsFileSystemDiskIopsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dnsName': ?dnsName,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'networkInterfaceIds': ?networkInterfaceIds,
      'networkType': ?networkType,
      'ownerId': ?ownerId,
      'preferredFileServerIp': ?preferredFileServerIp,
      'preferredSubnetId': ?preferredSubnetId,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'skipFinalBackup': ?skipFinalBackup,
      'storageCapacity': ?storageCapacity,
      'storageType': ?storageType,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'throughputCapacity': ?throughputCapacity,
      'vpcId': ?vpcId,
      'weeklyMaintenanceStartTime': ?weeklyMaintenanceStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryId: pulumi.decodeOptional(
        map['activeDirectoryId'],
        pulumi.decodeString,
      ),
      aliases: pulumi.decodeOptional(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      auditLogConfigurations: pulumi.decodeOptional(
        map['auditLogConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFileSystemAuditLogConfiguration.fromMap,
        ),
      ),
      automaticBackupRetentionDays: pulumi.decodeOptional(
        map['automaticBackupRetentionDays'],
        pulumi.decodeInt,
      ),
      backupId: pulumi.decodeOptional(map['backupId'], pulumi.decodeString),
      copyTagsToBackups: pulumi.decodeOptional(
        map['copyTagsToBackups'],
        pulumi.decodeBool,
      ),
      dailyAutomaticBackupStartTime: pulumi.decodeOptional(
        map['dailyAutomaticBackupStartTime'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptional(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      diskIopsConfigurations: pulumi.decodeOptional(
        map['diskIopsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFileSystemDiskIopsConfiguration.fromMap,
        ),
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      networkInterfaceIds: pulumi.decodeOptional(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      preferredFileServerIp: pulumi.decodeOptional(
        map['preferredFileServerIp'],
        pulumi.decodeString,
      ),
      preferredSubnetId: pulumi.decodeOptional(
        map['preferredSubnetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skipFinalBackup: pulumi.decodeOptional(
        map['skipFinalBackup'],
        pulumi.decodeBool,
      ),
      storageCapacity: pulumi.decodeOptional(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputCapacity: pulumi.decodeOptional(
        map['throughputCapacity'],
        pulumi.decodeInt,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      weeklyMaintenanceStartTime: pulumi.decodeOptional(
        map['weeklyMaintenanceStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
