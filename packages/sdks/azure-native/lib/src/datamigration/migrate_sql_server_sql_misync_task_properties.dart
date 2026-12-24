// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_sql_server_sql_misync_task_input.dart';

/// Properties for task that migrates SQL Server databases to Azure SQL Database Managed Instance sync scenario
class const MigrateSqlServerSqlMISyncTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Task input
  final pulumi.Input<MigrateSqlServerSqlMISyncTaskInput?>? input,

  /// Task type.
  /// Expected value is 'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'createdOn': ?createdOn,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateSqlServerSqlMISyncTaskInput,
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
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateSqlServerSqlMISyncTaskInput.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
