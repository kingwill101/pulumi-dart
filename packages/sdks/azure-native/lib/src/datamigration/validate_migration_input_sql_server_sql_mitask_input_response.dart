// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_share_response.dart';
import 'file_share_response.dart';
import 'migrate_sql_server_sql_midatabase_input_response.dart';
import 'sql_connection_info_response.dart';

/// Input for task that validates migration input for SQL to Azure SQL Managed Instance
class const ValidateMigrationInputSqlServerSqlMITaskInputResponse({
  /// SAS URI of Azure Storage Account Container to be used for storing backup files.
  required final pulumi.Input<BlobShareResponse> backupBlobShare,

  /// Backup file share information for all selected databases.
  final pulumi.Input<FileShareResponse?>? backupFileShare,

  /// Backup Mode to specify whether to use existing backup or create new backup.
  final pulumi.Input<String?>? backupMode,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlMIDatabaseInputResponse>>
  selectedDatabases,

  /// Logins to migrate
  final pulumi.Input<List<String>?>? selectedLogins,

  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupBlobShare':
          pulumi.Input.mapInputValue<BlobShareResponse, Map<String, dynamic>>(
            backupBlobShare,
            (value) => value.toMap(),
          ),
      'backupFileShare':
          ?pulumi.Input.mapOptionalInputValue<
            FileShareResponse,
            Map<String, dynamic>
          >(backupFileShare, (value) => value.toMap()),
      'backupMode': ?backupMode,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlMIDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlMIDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selectedLogins': ?selectedLogins,
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupBlobShare: pulumi.decodeObjectInput(
        map['backupBlobShare'],
        BlobShareResponse.fromMap,
      ),
      backupFileShare: pulumi.decodeOptionalObjectInput(
        map['backupFileShare'],
        FileShareResponse.fromMap,
      ),
      backupMode: pulumi.decodeOptionalInput(
        map['backupMode'],
        pulumi.decodeString,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlMIDatabaseInputResponse.fromMap,
        ),
      ),
      selectedLogins: pulumi.decodeOptionalInput(
        map['selectedLogins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
