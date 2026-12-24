// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_oracle_azure_db_postgre_sql_sync_database_input.dart';
import 'oracle_connection_info.dart';
import 'postgre_sql_connection_info.dart';

/// Input for the task that migrates Oracle databases to Azure Database for PostgreSQL for online migrations
class const MigrateOracleAzureDbPostgreSqlSyncTaskInput({
  /// Databases to migrate
  required final pulumi.Input<
    List<MigrateOracleAzureDbPostgreSqlSyncDatabaseInput>
  >
  selectedDatabases,

  /// Connection information for source Oracle
  required final pulumi.Input<OracleConnectionInfo> sourceConnectionInfo,

  /// Connection information for target Azure Database for PostgreSQL
  required final pulumi.Input<PostgreSqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateOracleAzureDbPostgreSqlSyncDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateOracleAzureDbPostgreSqlSyncDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            OracleConnectionInfo,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfo,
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
          MigrateOracleAzureDbPostgreSqlSyncDatabaseInput.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        OracleConnectionInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        PostgreSqlConnectionInfo.fromMap,
      ),
    );
  }
}
