// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbNodesDbNode({
  /// Additional information about the planned maintenance.
  required final pulumi.Input<String> additionalDetails,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the backup IP address associated with the database node. Use this OCID with either the [GetPrivateIp](https://docs.cloud.oracle.com/iaas/api/#/en/iaas/20160918/PrivateIp/GetPrivateIp) or the [GetPublicIpByPrivateIpId](https://docs.cloud.oracle.com/iaas/api/#/en/iaas/20160918/PublicIp/GetPublicIpByPrivateIpId) API to get the IP address needed to make a database connection.
  required final pulumi.Input<String> backupIpId,
  required final pulumi.Input<String> backupVnic2Id,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the backup VNIC.
  required final pulumi.Input<String> backupVnicId,

  /// The number of CPU cores enabled on the DB node.
  required final pulumi.Input<int> cpuCoreCount,

  /// The allocated local node storage in GBs on the DB node.
  required final pulumi.Input<int> dbNodeStorageSizeInGbs,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the ExaCC DB server associated with the database node.
  required final pulumi.Input<String> dbServerId,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the DB system.
  required final pulumi.Input<String> dbSystemId,

  /// The name of the Fault Domain the instance is contained in.
  required final pulumi.Input<String> faultDomain,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the host IP address associated with the database node. Use this OCID with either the [GetPrivateIp](https://docs.cloud.oracle.com/iaas/api/#/en/iaas/20160918/PrivateIp/GetPrivateIp) or the [GetPublicIpByPrivateIpId](https://docs.cloud.oracle.com/iaas/api/#/en/iaas/20160918/PublicIp/GetPublicIpByPrivateIpId) API to get the IP address needed to make a database connection.
  required final pulumi.Input<String> hostIpId,
  required final pulumi.Input<String> hostname,

  /// Information about the current lifecycle details.
  required final pulumi.Input<String> lifecycleDetails,

  /// Information about the current lifecycle state.
  required final pulumi.Input<String> lifecycleState,

  /// The type of database node maintenance.
  required final pulumi.Input<String> maintenanceType,

  /// The allocated memory in GBs on the DB Node.
  required final pulumi.Input<int> memorySizeInGbs,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the DB node.
  required final pulumi.Input<String> ocid,

  /// The size (in GB) of the block storage volume allocation for the DB system. This attribute applies only for virtual machine DB systems.
  required final pulumi.Input<int> softwareStorageSizeInGb,

  /// The date and time that the DB node was created.
  required final pulumi.Input<String> timeCreated,

  /// End date and time of maintenance window.
  required final pulumi.Input<String> timeMaintenanceWindowEnd,

  /// Start date and time of maintenance window.
  required final pulumi.Input<String> timeMaintenanceWindowStart,
  required final pulumi.Input<String> vnic2Id,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the VNIC.
  required final pulumi.Input<String> vnicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetails': additionalDetails,
      'backupIpId': backupIpId,
      'backupVnic2Id': backupVnic2Id,
      'backupVnicId': backupVnicId,
      'cpuCoreCount': cpuCoreCount,
      'dbNodeStorageSizeInGbs': dbNodeStorageSizeInGbs,
      'dbServerId': dbServerId,
      'dbSystemId': dbSystemId,
      'faultDomain': faultDomain,
      'hostIpId': hostIpId,
      'hostname': hostname,
      'lifecycleDetails': lifecycleDetails,
      'lifecycleState': lifecycleState,
      'maintenanceType': maintenanceType,
      'memorySizeInGbs': memorySizeInGbs,
      'ocid': ocid,
      'softwareStorageSizeInGb': softwareStorageSizeInGb,
      'timeCreated': timeCreated,
      'timeMaintenanceWindowEnd': timeMaintenanceWindowEnd,
      'timeMaintenanceWindowStart': timeMaintenanceWindowStart,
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
      dbNodeStorageSizeInGbs: pulumi.decodeInput(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServerId: pulumi.decodeInput(map['dbServerId'], pulumi.decodeString),
      dbSystemId: pulumi.decodeInput(map['dbSystemId'], pulumi.decodeString),
      faultDomain: pulumi.decodeInput(map['faultDomain'], pulumi.decodeString),
      hostIpId: pulumi.decodeInput(map['hostIpId'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      lifecycleDetails: pulumi.decodeInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      maintenanceType: pulumi.decodeInput(
        map['maintenanceType'],
        pulumi.decodeString,
      ),
      memorySizeInGbs: pulumi.decodeInput(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      softwareStorageSizeInGb: pulumi.decodeInput(
        map['softwareStorageSizeInGb'],
        pulumi.decodeInt,
      ),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
      timeMaintenanceWindowEnd: pulumi.decodeInput(
        map['timeMaintenanceWindowEnd'],
        pulumi.decodeString,
      ),
      timeMaintenanceWindowStart: pulumi.decodeInput(
        map['timeMaintenanceWindowStart'],
        pulumi.decodeString,
      ),
      vnic2Id: pulumi.decodeInput(map['vnic2Id'], pulumi.decodeString),
      vnicId: pulumi.decodeInput(map['vnicId'], pulumi.decodeString),
    );
  }
}
