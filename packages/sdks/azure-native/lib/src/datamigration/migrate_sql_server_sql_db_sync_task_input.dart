// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_sql_server_sql_db_sync_database_input.dart';
import 'migration_validation_options.dart';
import 'sql_connection_info.dart';

/// Input for the task that migrates on-prem SQL Server databases to Azure SQL Database for online migrations
class const MigrateSqlServerSqlDbSyncTaskInput({
  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlDbSyncDatabaseInput>>
  selectedDatabases,

  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfo> sourceConnectionInfo,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfo> targetConnectionInfo,

  /// Validation options
  final pulumi.Input<MigrationValidationOptions?>? validationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlDbSyncDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlDbSyncDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'validationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationValidationOptions,
            Map<String, dynamic>
          >(validationOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlDbSyncDatabaseInput.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      validationOptions: pulumi.decodeOptionalObjectInput(
        map['validationOptions'],
        MigrationValidationOptions.fromMap,
      ),
    );
  }
}
