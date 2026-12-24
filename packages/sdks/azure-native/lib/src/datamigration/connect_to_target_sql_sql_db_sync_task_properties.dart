// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_target_sql_sql_db_sync_task_input.dart';

/// Properties for the task that validates connection to SQL DB and target server requirements for online migration
class const ConnectToTargetSqlSqlDbSyncTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Task input
  final pulumi.Input<ConnectToTargetSqlSqlDbSyncTaskInput?>? input,

  /// Task type.
  /// Expected value is 'ConnectToTarget.SqlDb.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectToTargetSqlSqlDbSyncTaskInput,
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
        ConnectToTargetSqlSqlDbSyncTaskInput.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
