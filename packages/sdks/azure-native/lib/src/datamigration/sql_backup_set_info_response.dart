// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_backup_file_info_response.dart';

/// Information of backup set
class const SqlBackupSetInfoResponse({
  /// Backup end time.
  required final pulumi.Input<String> backupFinishDate,

  /// Backup set id.
  required final pulumi.Input<String> backupSetId,

  /// Backup start date.
  required final pulumi.Input<String> backupStartDate,

  /// Backup type.
  required final pulumi.Input<String> backupType,

  /// Media family count
  required final pulumi.Input<int> familyCount,

  /// First LSN of the backup set.
  required final pulumi.Input<String> firstLSN,

  /// Has Backup Checksums
  required final pulumi.Input<bool> hasBackupChecksums,

  /// The reasons why the backup set is ignored
  required final pulumi.Input<List<String>> ignoreReasons,

  /// Whether this backup set has been restored or not.
  required final pulumi.Input<bool> isBackupRestored,

  /// Last LSN of the backup set.
  required final pulumi.Input<String> lastLSN,

  /// List of files in the backup set.
  required final pulumi.Input<List<SqlBackupFileInfoResponse>>
  listOfBackupFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupFinishDate': backupFinishDate,
      'backupSetId': backupSetId,
      'backupStartDate': backupStartDate,
      'backupType': backupType,
      'familyCount': familyCount,
      'firstLSN': firstLSN,
      'hasBackupChecksums': hasBackupChecksums,
      'ignoreReasons': ignoreReasons,
      'isBackupRestored': isBackupRestored,
      'lastLSN': lastLSN,
      'listOfBackupFiles':
          pulumi.Input.mapInputValue<
            List<SqlBackupFileInfoResponse>,
            List<Map<String, dynamic>>
          >(
            listOfBackupFiles,
            (value) =>
                pulumi.Input.encodeList<
                  SqlBackupFileInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupFinishDate: pulumi.decodeInput(
        map['backupFinishDate'],
        pulumi.decodeString,
      ),
      backupSetId: pulumi.decodeInput(map['backupSetId'], pulumi.decodeString),
      backupStartDate: pulumi.decodeInput(
        map['backupStartDate'],
        pulumi.decodeString,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      familyCount: pulumi.decodeInput(map['familyCount'], pulumi.decodeInt),
      firstLSN: pulumi.decodeInput(map['firstLSN'], pulumi.decodeString),
      hasBackupChecksums: pulumi.decodeInput(
        map['hasBackupChecksums'],
        pulumi.decodeBool,
      ),
      ignoreReasons: pulumi.decodeInput(
        map['ignoreReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isBackupRestored: pulumi.decodeInput(
        map['isBackupRestored'],
        pulumi.decodeBool,
      ),
      lastLSN: pulumi.decodeInput(map['lastLSN'], pulumi.decodeString),
      listOfBackupFiles: pulumi.decodeInput(
        map['listOfBackupFiles'],
        (value) =>
            pulumi.decodeObjectList(value, SqlBackupFileInfoResponse.fromMap),
      ),
    );
  }
}
