// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_tables_sql_task_input.dart';

/// Properties for the task that collects user tables for the given list of databases
class const GetUserTablesSqlTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Task input
  final pulumi.Input<GetUserTablesSqlTaskInput?>? input,

  /// Task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'GetUserTables.Sql'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            GetUserTablesSqlTaskInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'taskId': ?taskId,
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
        GetUserTablesSqlTaskInput.fromMap,
      ),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
