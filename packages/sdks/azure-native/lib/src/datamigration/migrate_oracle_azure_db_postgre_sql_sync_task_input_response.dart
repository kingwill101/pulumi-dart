// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_oracle_azure_db_postgre_sql_sync_database_input_response.dart';
import 'oracle_connection_info_response.dart';
import 'postgre_sql_connection_info_response.dart';

/// Input for the task that migrates Oracle databases to Azure Database for PostgreSQL for online migrations
class const MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse({
  /// Databases to migrate
  required final pulumi.Input<
    List<MigrateOracleAzureDbPostgreSqlSyncDatabaseInputResponse>
  >
  selectedDatabases,

  /// Connection information for source Oracle
  required final pulumi.Input<OracleConnectionInfoResponse>
  sourceConnectionInfo,

  /// Connection information for target Azure Database for PostgreSQL
  required final pulumi.Input<PostgreSqlConnectionInfoResponse>
  targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateOracleAzureDbPostgreSqlSyncDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateOracleAzureDbPostgreSqlSyncDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            OracleConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfoResponse,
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
          MigrateOracleAzureDbPostgreSqlSyncDatabaseInputResponse.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        OracleConnectionInfoResponse.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        PostgreSqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
