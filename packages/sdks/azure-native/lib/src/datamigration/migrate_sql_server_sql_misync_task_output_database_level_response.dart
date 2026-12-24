// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_set_info_response.dart';
import 'reportable_exception_response.dart';

class const MigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse({
  /// Backup sets that are currently active (Either being uploaded or getting restored)
  required final pulumi.Input<List<BackupSetInfoResponse>> activeBackupSets,

  /// Name of container created in the Azure Storage account where backups are copied to
  required final pulumi.Input<String> containerName,

  /// Database migration end time
  required final pulumi.Input<String> endedOn,

  /// prefix string to use for querying errors for this database
  required final pulumi.Input<String> errorPrefix,

  /// Migration exceptions and warnings
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Details of full backup set
  required final pulumi.Input<BackupSetInfoResponse> fullBackupSetInfo,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Whether full backup has been applied to the target database or not
  required final pulumi.Input<bool> isFullBackupRestored,

  /// Last applied backup set information
  required final pulumi.Input<BackupSetInfoResponse> lastRestoredBackupSetInfo,

  /// Current state of database
  required final pulumi.Input<String> migrationState,

  /// Result type
  /// Expected value is 'DatabaseLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Name of the database
  required final pulumi.Input<String> sourceDatabaseName,

  /// Database migration start time
  required final pulumi.Input<String> startedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeBackupSets':
          pulumi.Input.mapInputValue<
            List<BackupSetInfoResponse>,
            List<Map<String, dynamic>>
          >(
            activeBackupSets,
            (value) =>
                pulumi.Input.encodeList<
                  BackupSetInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerName': containerName,
      'endedOn': endedOn,
      'errorPrefix': errorPrefix,
      'exceptionsAndWarnings':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            exceptionsAndWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fullBackupSetInfo':
          pulumi.Input.mapInputValue<
            BackupSetInfoResponse,
            Map<String, dynamic>
          >(fullBackupSetInfo, (value) => value.toMap()),
      'id': id,
      'isFullBackupRestored': isFullBackupRestored,
      'lastRestoredBackupSetInfo':
          pulumi.Input.mapInputValue<
            BackupSetInfoResponse,
            Map<String, dynamic>
          >(lastRestoredBackupSetInfo, (value) => value.toMap()),
      'migrationState': migrationState,
      'resultType': resultType,
      'sourceDatabaseName': sourceDatabaseName,
      'startedOn': startedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeBackupSets: pulumi.decodeInput(
        map['activeBackupSets'],
        (value) =>
            pulumi.decodeObjectList(value, BackupSetInfoResponse.fromMap),
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      errorPrefix: pulumi.decodeInput(map['errorPrefix'], pulumi.decodeString),
      exceptionsAndWarnings: pulumi.decodeInput(
        map['exceptionsAndWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      fullBackupSetInfo: pulumi.decodeObjectInput(
        map['fullBackupSetInfo'],
        BackupSetInfoResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isFullBackupRestored: pulumi.decodeInput(
        map['isFullBackupRestored'],
        pulumi.decodeBool,
      ),
      lastRestoredBackupSetInfo: pulumi.decodeObjectInput(
        map['lastRestoredBackupSetInfo'],
        BackupSetInfoResponse.fromMap,
      ),
      migrationState: pulumi.decodeInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceDatabaseName: pulumi.decodeInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
    );
  }
}
