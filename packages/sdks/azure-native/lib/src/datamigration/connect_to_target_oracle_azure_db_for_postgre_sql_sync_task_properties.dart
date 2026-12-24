// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_target_oracle_azure_db_for_postgre_sql_sync_task_input.dart';

/// Properties for the task that validates connection to Azure Database For PostgreSQL server and target server requirements for online migration for Oracle source.
class const ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Task input
  final pulumi.Input<ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskInput?>?
  input,

  /// Task type.
  /// Expected value is 'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskInput,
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
        ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskInput.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
