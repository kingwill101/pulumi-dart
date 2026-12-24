// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDbNode.
class const GetDbNodeResult({
  /// Additional information about the planned maintenance.
  final String? additionalDetails,

  /// ARN of the DB node.
  final String? arn,

  /// Oracle Cloud ID (OCID) of the backup IP address that's associated with the DB node.
  final String? backupIpId,

  /// OCID of the second backup VNIC.
  final String? backupVnic2Id,

  /// OCID of the backup VNIC.
  final String? backupVnicId,
  final String? cloudVmClusterId,

  /// Number of CPU cores enabled on the DB node.
  final int? cpuCoreCount,

  /// Date and time when the DB node was created.
  final String? createdAt,

  /// Unique identifier of the DB server that is associated with the DB node.
  final String? dbServerId,

  /// Amount of local node storage, in gigabytes (GB), allocated on the DB node.
  final int? dbStorageSizeInGbs,

  /// OCID of the DB system.
  final String? dbSystemId,

  /// Name of the fault domain the instance is contained in.
  final String? faultDomain,

  /// Floating IP address assigned to the DB node.
  final String? floatingIpAddress,

  /// OCID of the host IP address that's associated with the DB node.
  final String? hostIpId,

  /// Host name for the DB node.
  final String? hostname,
  final String? id,

  /// Type of database node maintenance. Either VMDB_REBOOT_MIGRATION or EXADBXS_REBOOT_MIGRATION.
  final String? maintenanceType,

  /// Allocated memory in GBs on the DB node.
  final int? memorySizeInGbs,

  /// Name of the OCI resource anchor for the DB node.
  final String? ociResourceAnchorName,

  /// OCID of the DB node.
  final String? ocid,

  /// Private IP address assigned to the DB node.
  final String? privateIpAddress,
  final String? region,

  /// Size (in GB) of the block storage volume allocation for the DB system.
  final int? softwareStorageSizeInGbs,

  /// Current status of the DB node.
  final String? status,

  /// Additional information about the status of the DB node.
  final String? statusReason,

  /// End date and time of the maintenance window.
  final String? timeMaintenanceWindowEnd,

  /// Start date and time of the maintenance window.
  final String? timeMaintenanceWindowStart,

  /// Total number of CPU cores reserved on the DB node.
  final int? totalCpuCoreCount,

  /// OCID of the second VNIC.
  final String? vnic2Id,

  /// OCID of the VNIC.
  final String? vnicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetails': ?additionalDetails,
      'arn': ?arn,
      'backupIpId': ?backupIpId,
      'backupVnic2Id': ?backupVnic2Id,
      'backupVnicId': ?backupVnicId,
      'cloudVmClusterId': ?cloudVmClusterId,
      'cpuCoreCount': ?cpuCoreCount,
      'createdAt': ?createdAt,
      'dbServerId': ?dbServerId,
      'dbStorageSizeInGbs': ?dbStorageSizeInGbs,
      'dbSystemId': ?dbSystemId,
      'faultDomain': ?faultDomain,
      'floatingIpAddress': ?floatingIpAddress,
      'hostIpId': ?hostIpId,
      'hostname': ?hostname,
      'id': ?id,
      'maintenanceType': ?maintenanceType,
      'memorySizeInGbs': ?memorySizeInGbs,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ocid': ?ocid,
      'privateIpAddress': ?privateIpAddress,
      'region': ?region,
      'softwareStorageSizeInGbs': ?softwareStorageSizeInGbs,
      'status': ?status,
      'statusReason': ?statusReason,
      'timeMaintenanceWindowEnd': ?timeMaintenanceWindowEnd,
      'timeMaintenanceWindowStart': ?timeMaintenanceWindowStart,
      'totalCpuCoreCount': ?totalCpuCoreCount,
      'vnic2Id': ?vnic2Id,
      'vnicId': ?vnicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDetails: pulumi.decodeOptional(
        map['additionalDetails'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      backupIpId: pulumi.decodeOptional(map['backupIpId'], pulumi.decodeString),
      backupVnic2Id: pulumi.decodeOptional(
        map['backupVnic2Id'],
        pulumi.decodeString,
      ),
      backupVnicId: pulumi.decodeOptional(
        map['backupVnicId'],
        pulumi.decodeString,
      ),
      cloudVmClusterId: pulumi.decodeOptional(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeOptional(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dbServerId: pulumi.decodeOptional(map['dbServerId'], pulumi.decodeString),
      dbStorageSizeInGbs: pulumi.decodeOptional(
        map['dbStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbSystemId: pulumi.decodeOptional(map['dbSystemId'], pulumi.decodeString),
      faultDomain: pulumi.decodeOptional(
        map['faultDomain'],
        pulumi.decodeString,
      ),
      floatingIpAddress: pulumi.decodeOptional(
        map['floatingIpAddress'],
        pulumi.decodeString,
      ),
      hostIpId: pulumi.decodeOptional(map['hostIpId'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maintenanceType: pulumi.decodeOptional(
        map['maintenanceType'],
        pulumi.decodeString,
      ),
      memorySizeInGbs: pulumi.decodeOptional(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      ociResourceAnchorName: pulumi.decodeOptional(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptional(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      softwareStorageSizeInGbs: pulumi.decodeOptional(
        map['softwareStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      timeMaintenanceWindowEnd: pulumi.decodeOptional(
        map['timeMaintenanceWindowEnd'],
        pulumi.decodeString,
      ),
      timeMaintenanceWindowStart: pulumi.decodeOptional(
        map['timeMaintenanceWindowStart'],
        pulumi.decodeString,
      ),
      totalCpuCoreCount: pulumi.decodeOptional(
        map['totalCpuCoreCount'],
        pulumi.decodeInt,
      ),
      vnic2Id: pulumi.decodeOptional(map['vnic2Id'], pulumi.decodeString),
      vnicId: pulumi.decodeOptional(map['vnicId'], pulumi.decodeString),
    );
  }
}
