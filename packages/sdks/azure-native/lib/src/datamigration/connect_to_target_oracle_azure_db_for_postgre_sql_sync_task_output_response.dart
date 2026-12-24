// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_target_oracle_azure_db_for_postgre_sql_sync_task_output_response_database_schema_map.dart';
import 'reportable_exception_response.dart';

/// Output for the task that validates connection to Azure Database for PostgreSQL and target server requirements for Oracle source.
class const ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskOutputResponse({
  /// Mapping of schemas per database
  final pulumi.Input<
    List<
      ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskOutputResponseDatabaseSchemaMap
    >?
  >?
  databaseSchemaMap,

  /// List of databases on target server
  required final pulumi.Input<List<String>> databases,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Version of the target server
  required final pulumi.Input<String> targetServerVersion,

  /// Validation errors associated with the task
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseSchemaMap':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskOutputResponseDatabaseSchemaMap
            >,
            List<Map<String, dynamic>>
          >(
            databaseSchemaMap,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskOutputResponseDatabaseSchemaMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databases': databases,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerVersion': targetServerVersion,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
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
      databaseSchemaMap: pulumi.decodeOptionalInput(
        map['databaseSchemaMap'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskOutputResponseDatabaseSchemaMap
              .fromMap,
        ),
      ),
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
