// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_backup_info_response.dart';
import 'reportable_exception_response.dart';

/// Output for task that validates migration input for SQL to Azure SQL Managed Instance migrations
class const ValidateMigrationInputSqlServerSqlMITaskOutputResponse({
  /// Errors associated with the BackupFolder path
  required final pulumi.Input<List<ReportableExceptionResponse>>
  backupFolderErrors,

  /// Errors associated with backup share user name and password credentials
  required final pulumi.Input<List<ReportableExceptionResponse>>
  backupShareCredentialsErrors,

  /// Errors associated with the storage account provided.
  required final pulumi.Input<List<ReportableExceptionResponse>>
  backupStorageAccountErrors,

  /// Information about backup files when existing backup mode is used.
  final pulumi.Input<DatabaseBackupInfoResponse?>? databaseBackupInfo,

  /// Errors associated with existing backup files.
  required final pulumi.Input<List<ReportableExceptionResponse>>
  existingBackupErrors,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Name of database
  required final pulumi.Input<String> name,

  /// Errors associated with the RestoreDatabaseName
  required final pulumi.Input<List<ReportableExceptionResponse>>
  restoreDatabaseNameErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupFolderErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            backupFolderErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backupShareCredentialsErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            backupShareCredentialsErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backupStorageAccountErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            backupStorageAccountErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databaseBackupInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseBackupInfoResponse,
            Map<String, dynamic>
          >(databaseBackupInfo, (value) => value.toMap()),
      'existingBackupErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            existingBackupErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'name': name,
      'restoreDatabaseNameErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            restoreDatabaseNameErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupFolderErrors: pulumi.decodeInput(
        map['backupFolderErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      backupShareCredentialsErrors: pulumi.decodeInput(
        map['backupShareCredentialsErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      backupStorageAccountErrors: pulumi.decodeInput(
        map['backupStorageAccountErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      databaseBackupInfo: pulumi.decodeOptionalObjectInput(
        map['databaseBackupInfo'],
        DatabaseBackupInfoResponse.fromMap,
      ),
      existingBackupErrors: pulumi.decodeInput(
        map['existingBackupErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      restoreDatabaseNameErrors: pulumi.decodeInput(
        map['restoreDatabaseNameErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
