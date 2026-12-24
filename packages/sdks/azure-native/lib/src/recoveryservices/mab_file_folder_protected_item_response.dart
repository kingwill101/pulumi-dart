// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mab_file_folder_protected_item_extended_info_response.dart';

/// MAB workload-specific backup item.
class const MabFileFolderProtectedItemResponse({
  /// Type of backup management for the backed up item.
  required final pulumi.Input<String> backupManagementType,

  /// Name of the backup set the backup item belongs to
  final pulumi.Input<String?>? backupSetName,

  /// Name of the computer associated with this backup item.
  final pulumi.Input<String?>? computerName,

  /// Unique name of container
  final pulumi.Input<String?>? containerName,

  /// Create mode to indicate recovery of existing soft deleted data source or creation of new data source.
  final pulumi.Input<String?>? createMode,

  /// Sync time for deferred deletion in UTC
  final pulumi.Input<double?>? deferredDeleteSyncTimeInUTC,

  /// Time for deferred deletion in UTC
  final pulumi.Input<String?>? deferredDeleteTimeInUTC,

  /// Time remaining before the DS marked for deferred delete is permanently deleted
  final pulumi.Input<String?>? deferredDeleteTimeRemaining,

  /// Additional information with this backup item.
  final pulumi.Input<MabFileFolderProtectedItemExtendedInfoResponse?>?
  extendedInfo,

  /// Friendly name of this backup item.
  final pulumi.Input<String?>? friendlyName,

  /// Flag to identify whether datasource is protected in archive
  final pulumi.Input<bool?>? isArchiveEnabled,

  /// Flag to identify whether the deferred deleted DS is to be purged soon
  final pulumi.Input<bool?>? isDeferredDeleteScheduleUpcoming,

  /// Flag to identify that deferred deleted DS is to be moved into Pause state
  final pulumi.Input<bool?>? isRehydrate,

  /// Flag to identify whether the DS is scheduled for deferred delete
  final pulumi.Input<bool?>? isScheduledForDeferredDelete,

  /// Status of last backup operation.
  final pulumi.Input<String?>? lastBackupStatus,

  /// Timestamp of the last backup operation on this backup item.
  final pulumi.Input<String?>? lastBackupTime,

  /// Timestamp when the last (latest) backup copy was created for this backup item.
  final pulumi.Input<String?>? lastRecoveryPoint,

  /// ID of the backup policy with which this item is backed up.
  final pulumi.Input<String?>? policyId,

  /// Name of the policy used for protection
  final pulumi.Input<String?>? policyName,

  /// backup item type.
  /// Expected value is 'MabFileFolderProtectedItem'.
  required final pulumi.Input<String> protectedItemType,

  /// Protected, ProtectionStopped, IRPending or ProtectionError
  final pulumi.Input<String?>? protectionState,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Soft delete retention period in days
  final pulumi.Input<int?>? softDeleteRetentionPeriodInDays,

  /// ARM ID of the resource to be backed up.
  final pulumi.Input<String?>? sourceResourceId,

  /// ID of the vault which protects this item
  required final pulumi.Input<String> vaultId,

  /// Type of workload this item represents.
  required final pulumi.Input<String> workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'backupSetName': ?backupSetName,
      'computerName': ?computerName,
      'containerName': ?containerName,
      'createMode': ?createMode,
      'deferredDeleteSyncTimeInUTC': ?deferredDeleteSyncTimeInUTC,
      'deferredDeleteTimeInUTC': ?deferredDeleteTimeInUTC,
      'deferredDeleteTimeRemaining': ?deferredDeleteTimeRemaining,
      'extendedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            MabFileFolderProtectedItemExtendedInfoResponse,
            Map<String, dynamic>
          >(extendedInfo, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'isArchiveEnabled': ?isArchiveEnabled,
      'isDeferredDeleteScheduleUpcoming': ?isDeferredDeleteScheduleUpcoming,
      'isRehydrate': ?isRehydrate,
      'isScheduledForDeferredDelete': ?isScheduledForDeferredDelete,
      'lastBackupStatus': ?lastBackupStatus,
      'lastBackupTime': ?lastBackupTime,
      'lastRecoveryPoint': ?lastRecoveryPoint,
      'policyId': ?policyId,
      'policyName': ?policyName,
      'protectedItemType': protectedItemType,
      'protectionState': ?protectionState,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'softDeleteRetentionPeriodInDays': ?softDeleteRetentionPeriodInDays,
      'sourceResourceId': ?sourceResourceId,
      'vaultId': vaultId,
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
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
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
      deferredDeleteSyncTimeInUTC: pulumi.decodeOptionalInput(
        map['deferredDeleteSyncTimeInUTC'],
        pulumi.decodeNumber,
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
        MabFileFolderProtectedItemExtendedInfoResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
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
      lastBackupStatus: pulumi.decodeOptionalInput(
        map['lastBackupStatus'],
        pulumi.decodeString,
      ),
      lastBackupTime: pulumi.decodeOptionalInput(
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
      protectedItemType: pulumi.decodeInput(
        map['protectedItemType'],
        pulumi.decodeString,
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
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
      workloadType: pulumi.decodeInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
