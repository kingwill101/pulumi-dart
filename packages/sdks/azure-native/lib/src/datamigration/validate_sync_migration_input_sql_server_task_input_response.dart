// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_sql_server_sql_db_sync_database_input_response.dart';
import 'sql_connection_info_response.dart';

/// Input for task that validates migration input for SQL sync migrations
class const ValidateSyncMigrationInputSqlServerTaskInputResponse({
  /// Databases to migrate
  required final pulumi.Input<
    List<MigrateSqlServerSqlDbSyncDatabaseInputResponse>
  >
  selectedDatabases,

  /// Information for connecting to source SQL server
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlDbSyncDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlDbSyncDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlDbSyncDatabaseInputResponse.fromMap,
        ),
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
