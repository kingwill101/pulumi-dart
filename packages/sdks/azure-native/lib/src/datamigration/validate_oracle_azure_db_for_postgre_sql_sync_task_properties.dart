// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_oracle_azure_db_postgre_sql_sync_task_input.dart';

/// Properties for the task that validates a migration for Oracle to Azure Database for PostgreSQL for online migrations
class const ValidateOracleAzureDbForPostgreSqlSyncTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Input for the task that migrates Oracle databases to Azure Database for PostgreSQL for online migrations
  final pulumi.Input<MigrateOracleAzureDbPostgreSqlSyncTaskInput?>? input,

  /// Task type.
  /// Expected value is 'Validate.Oracle.AzureDbPostgreSql.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateOracleAzureDbPostgreSqlSyncTaskInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientData: pulumi.decodeOptionalInput(
        map['clientData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateOracleAzureDbPostgreSqlSyncTaskInput.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
