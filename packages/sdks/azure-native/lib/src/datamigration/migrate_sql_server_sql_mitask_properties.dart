// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_sql_server_sql_mitask_input.dart';

/// Properties for task that migrates SQL Server databases to Azure SQL Database Managed Instance
class const MigrateSqlServerSqlMITaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Task input
  final pulumi.Input<MigrateSqlServerSqlMITaskInput?>? input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// parent task id
  final pulumi.Input<String?>? parentTaskId,

  /// task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.SqlServer.AzureSqlDbMI'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'createdOn': ?createdOn,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateSqlServerSqlMITaskInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isCloneable': ?isCloneable,
      'parentTaskId': ?parentTaskId,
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
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateSqlServerSqlMITaskInput.fromMap,
      ),
      isCloneable: pulumi.decodeOptionalInput(
        map['isCloneable'],
        pulumi.decodeBool,
      ),
      parentTaskId: pulumi.decodeOptionalInput(
        map['parentTaskId'],
        pulumi.decodeString,
      ),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
