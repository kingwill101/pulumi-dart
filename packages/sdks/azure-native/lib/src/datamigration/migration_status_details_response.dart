// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_backup_set_info_response.dart';

/// Detailed status of current migration.
class const MigrationStatusDetailsResponse({
  /// Backup sets that are currently active.
  required final pulumi.Input<List<SqlBackupSetInfoResponse>> activeBackupSets,

  /// Name of blob container.
  required final pulumi.Input<String> blobContainerName,

  /// Complete restore error message, if any
  required final pulumi.Input<String> completeRestoreErrorMessage,

  /// File name that is currently being restored.
  required final pulumi.Input<String> currentRestoringFilename,

  /// File upload blocking errors, if any.
  required final pulumi.Input<List<String>> fileUploadBlockingErrors,

  /// Details of full backup set.
  required final pulumi.Input<SqlBackupSetInfoResponse> fullBackupSetInfo,

  /// Files that are not valid backup files.
  required final pulumi.Input<List<String>> invalidFiles,

  /// Whether full backup has been applied to the target database or not.
  required final pulumi.Input<bool> isFullBackupRestored,

  /// Last applied backup set information.
  required final pulumi.Input<SqlBackupSetInfoResponse>
  lastRestoredBackupSetInfo,

  /// Last restored file name.
  required final pulumi.Input<String> lastRestoredFilename,

  /// Current State of Migration.
  required final pulumi.Input<String> migrationState,

  /// Total pending log backups.
  required final pulumi.Input<int> pendingLogBackupsCount,

  /// Restore blocking reason, if any
  required final pulumi.Input<String> restoreBlockingReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeBackupSets':
          pulumi.Input.mapInputValue<
            List<SqlBackupSetInfoResponse>,
            List<Map<String, dynamic>>
          >(
            activeBackupSets,
            (value) =>
                pulumi.Input.encodeList<
                  SqlBackupSetInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'blobContainerName': blobContainerName,
      'completeRestoreErrorMessage': completeRestoreErrorMessage,
      'currentRestoringFilename': currentRestoringFilename,
      'fileUploadBlockingErrors': fileUploadBlockingErrors,
      'fullBackupSetInfo':
          pulumi.Input.mapInputValue<
            SqlBackupSetInfoResponse,
            Map<String, dynamic>
          >(fullBackupSetInfo, (value) => value.toMap()),
      'invalidFiles': invalidFiles,
      'isFullBackupRestored': isFullBackupRestored,
      'lastRestoredBackupSetInfo':
          pulumi.Input.mapInputValue<
            SqlBackupSetInfoResponse,
            Map<String, dynamic>
          >(lastRestoredBackupSetInfo, (value) => value.toMap()),
      'lastRestoredFilename': lastRestoredFilename,
      'migrationState': migrationState,
      'pendingLogBackupsCount': pendingLogBackupsCount,
      'restoreBlockingReason': restoreBlockingReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeBackupSets: pulumi.decodeInput(
        map['activeBackupSets'],
        (value) =>
            pulumi.decodeObjectList(value, SqlBackupSetInfoResponse.fromMap),
      ),
      blobContainerName: pulumi.decodeInput(
        map['blobContainerName'],
        pulumi.decodeString,
      ),
      completeRestoreErrorMessage: pulumi.decodeInput(
        map['completeRestoreErrorMessage'],
        pulumi.decodeString,
      ),
      currentRestoringFilename: pulumi.decodeInput(
        map['currentRestoringFilename'],
        pulumi.decodeString,
      ),
      fileUploadBlockingErrors: pulumi.decodeInput(
        map['fileUploadBlockingErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullBackupSetInfo: pulumi.decodeObjectInput(
        map['fullBackupSetInfo'],
        SqlBackupSetInfoResponse.fromMap,
      ),
      invalidFiles: pulumi.decodeInput(
        map['invalidFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isFullBackupRestored: pulumi.decodeInput(
        map['isFullBackupRestored'],
        pulumi.decodeBool,
      ),
      lastRestoredBackupSetInfo: pulumi.decodeObjectInput(
        map['lastRestoredBackupSetInfo'],
        SqlBackupSetInfoResponse.fromMap,
      ),
      lastRestoredFilename: pulumi.decodeInput(
        map['lastRestoredFilename'],
        pulumi.decodeString,
      ),
      migrationState: pulumi.decodeInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      pendingLogBackupsCount: pulumi.decodeInput(
        map['pendingLogBackupsCount'],
        pulumi.decodeInt,
      ),
      restoreBlockingReason: pulumi.decodeInput(
        map['restoreBlockingReason'],
        pulumi.decodeString,
      ),
    );
  }
}
