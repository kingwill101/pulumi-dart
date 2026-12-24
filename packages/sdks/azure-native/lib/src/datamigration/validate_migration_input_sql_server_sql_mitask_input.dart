// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_share.dart';
import 'file_share.dart';
import 'migrate_sql_server_sql_midatabase_input.dart';
import 'sql_connection_info.dart';

/// Input for task that validates migration input for SQL to Azure SQL Managed Instance
class const ValidateMigrationInputSqlServerSqlMITaskInput({
  /// SAS URI of Azure Storage Account Container to be used for storing backup files.
  required final pulumi.Input<BlobShare> backupBlobShare,

  /// Backup file share information for all selected databases.
  final pulumi.Input<FileShare?>? backupFileShare,

  /// Backup Mode to specify whether to use existing backup or create new backup.
  final pulumi.Input<dynamic>? backupMode,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlMIDatabaseInput>>
  selectedDatabases,

  /// Logins to migrate
  final pulumi.Input<List<String>?>? selectedLogins,

  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfo> sourceConnectionInfo,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupBlobShare':
          pulumi.Input.mapInputValue<BlobShare, Map<String, dynamic>>(
            backupBlobShare,
            (value) => value.toMap(),
          ),
      'backupFileShare':
          ?pulumi.Input.mapOptionalInputValue<FileShare, Map<String, dynamic>>(
            backupFileShare,
            (value) => value.toMap(),
          ),
      'backupMode': ?backupMode,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlMIDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlMIDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selectedLogins': ?selectedLogins,
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            sourceConnectionInfo,
            (value) => value.toMap(),
          ),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupBlobShare: pulumi.decodeObjectInput(
        map['backupBlobShare'],
        BlobShare.fromMap,
      ),
      backupFileShare: pulumi.decodeOptionalObjectInput(
        map['backupFileShare'],
        FileShare.fromMap,
      ),
      backupMode: pulumi.decodeOptionalInput(
        map['backupMode'],
        (value) => value,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlMIDatabaseInput.fromMap,
        ),
      ),
      selectedLogins: pulumi.decodeOptionalInput(
        map['selectedLogins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
    );
  }
}
