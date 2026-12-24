// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_iaa_svmhealth_details_response.dart';
import 'azure_iaa_svmprotected_item_extended_info_response.dart';
import 'extended_properties_response.dart';
import 'kpiresource_health_details_response.dart';

/// IaaS VM workload-specific backup item representing the Classic Compute VM.
class const AzureIaaSClassicComputeVMProtectedItemResponse({
  /// Type of backup management for the backed up item.
  required final pulumi.Input<String> backupManagementType,

  /// Name of the backup set the backup item belongs to
  final pulumi.Input<String?>? backupSetName,

  /// Unique name of container
  final pulumi.Input<String?>? containerName,

  /// Create mode to indicate recovery of existing soft deleted data source or creation of new data source.
  final pulumi.Input<String?>? createMode,

  /// Time for deferred deletion in UTC
  final pulumi.Input<String?>? deferredDeleteTimeInUTC,

  /// Time remaining before the DS marked for deferred delete is permanently deleted
  final pulumi.Input<String?>? deferredDeleteTimeRemaining,

  /// Additional information for this backup item.
  final pulumi.Input<AzureIaaSVMProtectedItemExtendedInfoResponse?>?
  extendedInfo,

  /// Extended Properties for Azure IaasVM Backup.
  final pulumi.Input<ExtendedPropertiesResponse?>? extendedProperties,

  /// Friendly name of the VM represented by this backup item.
  required final pulumi.Input<String> friendlyName,

  /// Health details on this backup item.
  final pulumi.Input<List<AzureIaaSVMHealthDetailsResponse>?>? healthDetails,

  /// Health status of protected item.
  required final pulumi.Input<String> healthStatus,

  /// Flag to identify whether datasource is protected in archive
  final pulumi.Input<bool?>? isArchiveEnabled,

  /// Flag to identify whether the deferred deleted DS is to be purged soon
  final pulumi.Input<bool?>? isDeferredDeleteScheduleUpcoming,

  /// Flag to identify that deferred deleted DS is to be moved into Pause state
  final pulumi.Input<bool?>? isRehydrate,

  /// Flag to identify whether the DS is scheduled for deferred delete
  final pulumi.Input<bool?>? isScheduledForDeferredDelete,

  /// Health details of different KPIs
  final pulumi.Input<Map<String, KPIResourceHealthDetailsResponse>?>?
  kpisHealths,

  /// Last backup operation status.
  final pulumi.Input<String?>? lastBackupStatus,

  /// Timestamp of the last backup operation on this backup item.
  required final pulumi.Input<String> lastBackupTime,

  /// Timestamp when the last (latest) backup copy was created for this backup item.
  final pulumi.Input<String?>? lastRecoveryPoint,

  /// ID of the backup policy with which this item is backed up.
  final pulumi.Input<String?>? policyId,

  /// Name of the policy used for protection
  final pulumi.Input<String?>? policyName,

  /// Data ID of the protected item.
  required final pulumi.Input<String> protectedItemDataId,

  /// backup item type.
  /// Expected value is 'Microsoft.ClassicCompute/virtualMachines'.
  required final pulumi.Input<String> protectedItemType,

  /// Backup state of this backup item.
  final pulumi.Input<String?>? protectionState,

  /// Backup status of this backup item.
  final pulumi.Input<String?>? protectionStatus,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Soft delete retention period in days
  final pulumi.Input<int?>? softDeleteRetentionPeriodInDays,

  /// ARM ID of the resource to be backed up.
  final pulumi.Input<String?>? sourceResourceId,

  /// ID of the vault which protects this item
  required final pulumi.Input<String> vaultId,

  /// Fully qualified ARM ID of the virtual machine represented by this item.
  required final pulumi.Input<String> virtualMachineId,

  /// Type of workload this item represents.
  required final pulumi.Input<String> workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'backupSetName': ?backupSetName,
      'containerName': ?containerName,
      'createMode': ?createMode,
      'deferredDeleteTimeInUTC': ?deferredDeleteTimeInUTC,
      'deferredDeleteTimeRemaining': ?deferredDeleteTimeRemaining,
      'extendedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AzureIaaSVMProtectedItemExtendedInfoResponse,
            Map<String, dynamic>
          >(extendedInfo, (value) => value.toMap()),
      'extendedProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedPropertiesResponse,
            Map<String, dynamic>
          >(extendedProperties, (value) => value.toMap()),
      'friendlyName': friendlyName,
      'healthDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureIaaSVMHealthDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            healthDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AzureIaaSVMHealthDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthStatus': healthStatus,
      'isArchiveEnabled': ?isArchiveEnabled,
      'isDeferredDeleteScheduleUpcoming': ?isDeferredDeleteScheduleUpcoming,
      'isRehydrate': ?isRehydrate,
      'isScheduledForDeferredDelete': ?isScheduledForDeferredDelete,
      'kpisHealths':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, KPIResourceHealthDetailsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            kpisHealths,
            (value) =>
                pulumi.Input.encodeMapValues<
                  KPIResourceHealthDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastBackupStatus': ?lastBackupStatus,
      'lastBackupTime': lastBackupTime,
      'lastRecoveryPoint': ?lastRecoveryPoint,
      'policyId': ?policyId,
      'policyName': ?policyName,
      'protectedItemDataId': protectedItemDataId,
      'protectedItemType': protectedItemType,
      'protectionState': ?protectionState,
      'protectionStatus': ?protectionStatus,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'softDeleteRetentionPeriodInDays': ?softDeleteRetentionPeriodInDays,
      'sourceResourceId': ?sourceResourceId,
      'vaultId': vaultId,
      'virtualMachineId': virtualMachineId,
      'workloadType': workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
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
        pulumi.decodeString,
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
        AzureIaaSVMProtectedItemExtendedInfoResponse.fromMap,
      ),
      extendedProperties: pulumi.decodeOptionalObjectInput(
        map['extendedProperties'],
        ExtendedPropertiesResponse.fromMap,
      ),
      friendlyName: pulumi.decodeInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthDetails: pulumi.decodeOptionalInput(
        map['healthDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureIaaSVMHealthDetailsResponse.fromMap,
        ),
      ),
      healthStatus: pulumi.decodeInput(
        map['healthStatus'],
        pulumi.decodeString,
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
        (value) => pulumi.decodeObjectMap(
          value,
          KPIResourceHealthDetailsResponse.fromMap,
        ),
      ),
      lastBackupStatus: pulumi.decodeOptionalInput(
        map['lastBackupStatus'],
        pulumi.decodeString,
      ),
      lastBackupTime: pulumi.decodeInput(
        map['lastBackupTime'],
        pulumi.decodeString,
      ),
      lastRecoveryPoint: pulumi.decodeOptionalInput(
        map['lastRecoveryPoint'],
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
      protectedItemDataId: pulumi.decodeInput(
        map['protectedItemDataId'],
        pulumi.decodeString,
      ),
      protectedItemType: pulumi.decodeInput(
        map['protectedItemType'],
        pulumi.decodeString,
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      protectionStatus: pulumi.decodeOptionalInput(
        map['protectionStatus'],
        pulumi.decodeString,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      softDeleteRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
      workloadType: pulumi.decodeInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
