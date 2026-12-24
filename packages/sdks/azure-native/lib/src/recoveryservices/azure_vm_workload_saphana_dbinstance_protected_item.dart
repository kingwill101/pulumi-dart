// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_vm_workload_protected_item_extended_info.dart';
import 'distributed_nodes_info.dart';
import 'kpiresource_health_details.dart';

/// Azure VM workload-specific protected item representing SAP HANA DBInstance.
class const AzureVmWorkloadSAPHanaDBInstanceProtectedItem({
  /// Name of the backup set the backup item belongs to
  final pulumi.Input<String?>? backupSetName,

  /// Unique name of container
  final pulumi.Input<String?>? containerName,

  /// Create mode to indicate recovery of existing soft deleted data source or creation of new data source.
  final pulumi.Input<dynamic>? createMode,

  /// Time for deferred deletion in UTC
  final pulumi.Input<String?>? deferredDeleteTimeInUTC,

  /// Time remaining before the DS marked for deferred delete is permanently deleted
  final pulumi.Input<String?>? deferredDeleteTimeRemaining,

  /// Additional information for this backup item.
  final pulumi.Input<AzureVmWorkloadProtectedItemExtendedInfo?>? extendedInfo,

  /// Flag to identify whether datasource is protected in archive
  final pulumi.Input<bool?>? isArchiveEnabled,

  /// Flag to identify whether the deferred deleted DS is to be purged soon
  final pulumi.Input<bool?>? isDeferredDeleteScheduleUpcoming,

  /// Flag to identify that deferred deleted DS is to be moved into Pause state
  final pulumi.Input<bool?>? isRehydrate,

  /// Flag to identify whether the DS is scheduled for deferred delete
  final pulumi.Input<bool?>? isScheduledForDeferredDelete,

  /// Health details of different KPIs
  final pulumi.Input<Map<String, KPIResourceHealthDetails>?>? kpisHealths,

  /// Last backup operation status. Possible values: Healthy, Unhealthy.
  final pulumi.Input<dynamic>? lastBackupStatus,

  /// Timestamp of the last backup operation on this backup item.
  final pulumi.Input<String?>? lastBackupTime,

  /// Timestamp when the last (latest) backup copy was created for this backup item.
  final pulumi.Input<String?>? lastRecoveryPoint,

  /// List of the nodes in case of distributed container.
  final pulumi.Input<List<DistributedNodesInfo>?>? nodesList,

  /// Parent name of the DB such as Instance or Availability Group.
  final pulumi.Input<String?>? parentName,

  /// Parent type of protected item, example: for a DB, standalone server or distributed
  final pulumi.Input<String?>? parentType,

  /// ID of the backup policy with which this item is backed up.
  final pulumi.Input<String?>? policyId,

  /// Name of the policy used for protection
  final pulumi.Input<String?>? policyName,

  /// Data ID of the protected item.
  final pulumi.Input<String?>? protectedItemDataSourceId,

  /// Health status of the backup item, evaluated based on last heartbeat received
  final pulumi.Input<dynamic>? protectedItemHealthStatus,

  /// backup item type.
  /// Expected value is 'AzureVmWorkloadSAPHanaDBInstance'.
  required final pulumi.Input<String> protectedItemType,

  /// Backup state of this backup item.
  final pulumi.Input<dynamic>? protectionState,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Host/Cluster Name for instance or AG
  final pulumi.Input<String?>? serverName,

  /// Soft delete retention period in days
  final pulumi.Input<int?>? softDeleteRetentionPeriodInDays,

  /// ARM ID of the resource to be backed up.
  final pulumi.Input<String?>? sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupSetName': ?backupSetName,
      'containerName': ?containerName,
      'createMode': ?createMode,
      'deferredDeleteTimeInUTC': ?deferredDeleteTimeInUTC,
      'deferredDeleteTimeRemaining': ?deferredDeleteTimeRemaining,
      'extendedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AzureVmWorkloadProtectedItemExtendedInfo,
            Map<String, dynamic>
          >(extendedInfo, (value) => value.toMap()),
      'isArchiveEnabled': ?isArchiveEnabled,
      'isDeferredDeleteScheduleUpcoming': ?isDeferredDeleteScheduleUpcoming,
      'isRehydrate': ?isRehydrate,
      'isScheduledForDeferredDelete': ?isScheduledForDeferredDelete,
      'kpisHealths':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, KPIResourceHealthDetails>,
            Map<String, Map<String, dynamic>>
          >(
            kpisHealths,
            (value) =>
                pulumi.Input.encodeMapValues<
                  KPIResourceHealthDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastBackupStatus': ?lastBackupStatus,
      'lastBackupTime': ?lastBackupTime,
      'lastRecoveryPoint': ?lastRecoveryPoint,
      'nodesList':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributedNodesInfo>,
            List<Map<String, dynamic>>
          >(
            nodesList,
            (value) =>
                pulumi.Input.encodeList<
                  DistributedNodesInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentName': ?parentName,
      'parentType': ?parentType,
      'policyId': ?policyId,
      'policyName': ?policyName,
      'protectedItemDataSourceId': ?protectedItemDataSourceId,
      'protectedItemHealthStatus': ?protectedItemHealthStatus,
      'protectedItemType': protectedItemType,
      'protectionState': ?protectionState,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'serverName': ?serverName,
      'softDeleteRetentionPeriodInDays': ?softDeleteRetentionPeriodInDays,
      'sourceResourceId': ?sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupSetName: pulumi.decodeOptionalInput(
        map['backupSetName'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      deferredDeleteTimeInUTC: pulumi.decodeOptionalInput(
        map['deferredDeleteTimeInUTC'],
        pulumi.decodeString,
      ),
      deferredDeleteTimeRemaining: pulumi.decodeOptionalInput(
        map['deferredDeleteTimeRemaining'],
        pulumi.decodeString,
      ),
      extendedInfo: pulumi.decodeOptionalObjectInput(
        map['extendedInfo'],
        AzureVmWorkloadProtectedItemExtendedInfo.fromMap,
      ),
      isArchiveEnabled: pulumi.decodeOptionalInput(
        map['isArchiveEnabled'],
        pulumi.decodeBool,
      ),
      isDeferredDeleteScheduleUpcoming: pulumi.decodeOptionalInput(
        map['isDeferredDeleteScheduleUpcoming'],
        pulumi.decodeBool,
      ),
      isRehydrate: pulumi.decodeOptionalInput(
        map['isRehydrate'],
        pulumi.decodeBool,
      ),
      isScheduledForDeferredDelete: pulumi.decodeOptionalInput(
        map['isScheduledForDeferredDelete'],
        pulumi.decodeBool,
      ),
      kpisHealths: pulumi.decodeOptionalInput(
        map['kpisHealths'],
        (value) =>
            pulumi.decodeObjectMap(value, KPIResourceHealthDetails.fromMap),
      ),
      lastBackupStatus: pulumi.decodeOptionalInput(
        map['lastBackupStatus'],
        (value) => value,
      ),
      lastBackupTime: pulumi.decodeOptionalInput(
        map['lastBackupTime'],
        pulumi.decodeString,
      ),
      lastRecoveryPoint: pulumi.decodeOptionalInput(
        map['lastRecoveryPoint'],
        pulumi.decodeString,
      ),
      nodesList: pulumi.decodeOptionalInput(
        map['nodesList'],
        (value) => pulumi.decodeObjectList(value, DistributedNodesInfo.fromMap),
      ),
      parentName: pulumi.decodeOptionalInput(
        map['parentName'],
        pulumi.decodeString,
      ),
      parentType: pulumi.decodeOptionalInput(
        map['parentType'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      protectedItemDataSourceId: pulumi.decodeOptionalInput(
        map['protectedItemDataSourceId'],
        pulumi.decodeString,
      ),
      protectedItemHealthStatus: pulumi.decodeOptionalInput(
        map['protectedItemHealthStatus'],
        (value) => value,
      ),
      protectedItemType: pulumi.decodeInput(
        map['protectedItemType'],
        pulumi.decodeString,
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        (value) => value,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      softDeleteRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
