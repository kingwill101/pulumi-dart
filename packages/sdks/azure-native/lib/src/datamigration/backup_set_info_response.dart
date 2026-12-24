// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_file_info_response.dart';

/// Information of backup set
class const BackupSetInfoResponse({
  /// Date and time that the backup operation finished
  final pulumi.Input<String?>? backupFinishedDate,

  /// Id for the set of backup files
  final pulumi.Input<String?>? backupSetId,

  /// Date and time that the backup operation began
  final pulumi.Input<String?>? backupStartDate,

  /// Enum of the different backup types
  final pulumi.Input<String?>? backupType,

  /// Name of the database to which the backup set belongs
  final pulumi.Input<String?>? databaseName,

  /// First log sequence number of the backup file
  final pulumi.Input<String?>? firstLsn,

  /// Whether the backup set is restored or not
  final pulumi.Input<bool?>? isBackupRestored,

  /// Last log sequence number of the backup file
  final pulumi.Input<String?>? lastLsn,

  /// Last modified time of the backup file in share location
  final pulumi.Input<String?>? lastModifiedTime,

  /// List of files in the backup set
  final pulumi.Input<List<BackupFileInfoResponse>?>? listOfBackupFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupFinishedDate': ?backupFinishedDate,
      'backupSetId': ?backupSetId,
      'backupStartDate': ?backupStartDate,
      'backupType': ?backupType,
      'databaseName': ?databaseName,
      'firstLsn': ?firstLsn,
      'isBackupRestored': ?isBackupRestored,
      'lastLsn': ?lastLsn,
      'lastModifiedTime': ?lastModifiedTime,
      'listOfBackupFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackupFileInfoResponse>,
            List<Map<String, dynamic>>
          >(
            listOfBackupFiles,
            (value) =>
                pulumi.Input.encodeList<
                  BackupFileInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupFinishedDate: pulumi.decodeOptionalInput(
        map['backupFinishedDate'],
        pulumi.decodeString,
      ),
      backupSetId: pulumi.decodeOptionalInput(
        map['backupSetId'],
        pulumi.decodeString,
      ),
      backupStartDate: pulumi.decodeOptionalInput(
        map['backupStartDate'],
        pulumi.decodeString,
      ),
      backupType: pulumi.decodeOptionalInput(
        map['backupType'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      firstLsn: pulumi.decodeOptionalInput(
        map['firstLsn'],
        pulumi.decodeString,
      ),
      isBackupRestored: pulumi.decodeOptionalInput(
        map['isBackupRestored'],
        pulumi.decodeBool,
      ),
      lastLsn: pulumi.decodeOptionalInput(map['lastLsn'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      listOfBackupFiles: pulumi.decodeOptionalInput(
        map['listOfBackupFiles'],
        (value) =>
            pulumi.decodeObjectList(value, BackupFileInfoResponse.fromMap),
      ),
    );
  }
}
