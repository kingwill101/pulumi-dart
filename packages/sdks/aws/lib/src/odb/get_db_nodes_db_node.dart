// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbNodesDbNode({
  /// Additional information about the planned maintenance.
  required final pulumi.Input<String> additionalDetails,

  /// ARN of the DB node.
  required final pulumi.Input<String> arn,

  /// Oracle Cloud ID (OCID) of the backup IP address that's associated with the DB node.
  required final pulumi.Input<String> backupIpId,

  /// OCID of the second backup virtual network interface card (VNIC) for the DB node.
  required final pulumi.Input<String> backupVnic2Id,

  /// OCID of the backup VNIC for the DB node.
  required final pulumi.Input<String> backupVnicId,

  /// Number of CPU cores enabled on the DB node.
  required final pulumi.Input<int> cpuCoreCount,

  /// Date and time when the DB node was created.
  required final pulumi.Input<String> createdAt,

  /// Amount of local node storage, in gigabytes (GB), that's allocated on the DB node.
  required final pulumi.Input<int> dbNodeStorageSize,

  /// Unique identifier of the database server that's associated with the DB node.
  required final pulumi.Input<String> dbServerId,

  /// OCID of the DB system.
  required final pulumi.Input<String> dbSystemId,

  /// Name of the fault domain where the DB node is located.
  required final pulumi.Input<String> faultDomain,

  /// OCID of the host IP address that's associated with the DB node.
  required final pulumi.Input<String> hostIpId,

  /// Host name for the DB node.
  required final pulumi.Input<String> hostname,

  /// Unique identifier of the DB node.
  required final pulumi.Input<String> id,

  /// Type of maintenance the DB node is undergoing.
  required final pulumi.Input<String> maintenanceType,

  /// Amount of memory, in gigabytes (GB), that's allocated on the DB node.
  required final pulumi.Input<int> memorySize,

  /// Name of the OCI resource anchor for the DB node.
  required final pulumi.Input<String> ociResourceAnchorName,

  /// OCID of the DB node.
  required final pulumi.Input<String> ocid,

  /// Size of the block storage volume, in gigabytes (GB), that's allocated for the DB system. This attribute applies only for virtual machine DB systems.
  required final pulumi.Input<int> softwareStorageSize,

  /// Current status of the DB node.
  required final pulumi.Input<String> status,

  /// Additional information about the status of the DB node.
  required final pulumi.Input<String> statusReason,

  /// End date and time of the maintenance window.
  required final pulumi.Input<String> timeMaintenanceWindowEnd,

  /// Start date and time of the maintenance window.
  required final pulumi.Input<String> timeMaintenanceWindowStart,

  /// Total number of CPU cores reserved on the DB node.
  required final pulumi.Input<int> totalCpuCoreCount,

  /// OCID of the second VNIC.
  required final pulumi.Input<String> vnic2Id,

  /// OCID of the VNIC.
  required final pulumi.Input<String> vnicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetails': additionalDetails,
      'arn': arn,
      'backupIpId': backupIpId,
      'backupVnic2Id': backupVnic2Id,
      'backupVnicId': backupVnicId,
      'cpuCoreCount': cpuCoreCount,
      'createdAt': createdAt,
      'dbNodeStorageSize': dbNodeStorageSize,
      'dbServerId': dbServerId,
      'dbSystemId': dbSystemId,
      'faultDomain': faultDomain,
      'hostIpId': hostIpId,
      'hostname': hostname,
      'id': id,
      'maintenanceType': maintenanceType,
      'memorySize': memorySize,
      'ociResourceAnchorName': ociResourceAnchorName,
      'ocid': ocid,
      'softwareStorageSize': softwareStorageSize,
      'status': status,
      'statusReason': statusReason,
      'timeMaintenanceWindowEnd': timeMaintenanceWindowEnd,
      'timeMaintenanceWindowStart': timeMaintenanceWindowStart,
      'totalCpuCoreCount': totalCpuCoreCount,
      'vnic2Id': vnic2Id,
      'vnicId': vnicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDetails: pulumi.decodeInput(
        map['additionalDetails'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      backupIpId: pulumi.decodeInput(map['backupIpId'], pulumi.decodeString),
      backupVnic2Id: pulumi.decodeInput(
        map['backupVnic2Id'],
        pulumi.decodeString,
      ),
      backupVnicId: pulumi.decodeInput(
        map['backupVnicId'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dbNodeStorageSize: pulumi.decodeInput(
        map['dbNodeStorageSize'],
        pulumi.decodeInt,
      ),
      dbServerId: pulumi.decodeInput(map['dbServerId'], pulumi.decodeString),
      dbSystemId: pulumi.decodeInput(map['dbSystemId'], pulumi.decodeString),
      faultDomain: pulumi.decodeInput(map['faultDomain'], pulumi.decodeString),
      hostIpId: pulumi.decodeInput(map['hostIpId'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      maintenanceType: pulumi.decodeInput(
        map['maintenanceType'],
        pulumi.decodeString,
      ),
      memorySize: pulumi.decodeInput(map['memorySize'], pulumi.decodeInt),
      ociResourceAnchorName: pulumi.decodeInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      softwareStorageSize: pulumi.decodeInput(
        map['softwareStorageSize'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      timeMaintenanceWindowEnd: pulumi.decodeInput(
        map['timeMaintenanceWindowEnd'],
        pulumi.decodeString,
      ),
      timeMaintenanceWindowStart: pulumi.decodeInput(
        map['timeMaintenanceWindowStart'],
        pulumi.decodeString,
      ),
      totalCpuCoreCount: pulumi.decodeInput(
        map['totalCpuCoreCount'],
        pulumi.decodeInt,
      ),
      vnic2Id: pulumi.decodeInput(map['vnic2Id'], pulumi.decodeString),
      vnicId: pulumi.decodeInput(map['vnicId'], pulumi.decodeString),
    );
  }
}
