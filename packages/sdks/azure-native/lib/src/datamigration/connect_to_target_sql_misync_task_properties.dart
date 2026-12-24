// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_target_sql_misync_task_input.dart';

/// Properties for the task that validates connection to Azure SQL Database Managed Instance
class const ConnectToTargetSqlMISyncTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Task input
  final pulumi.Input<ConnectToTargetSqlMISyncTaskInput?>? input,

  /// Task type.
  /// Expected value is 'ConnectToTarget.AzureSqlDbMI.Sync.LRS'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectToTargetSqlMISyncTaskInput,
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
        ConnectToTargetSqlMISyncTaskInput.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
