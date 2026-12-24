// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_ssis_task_input.dart';

/// Properties for task that migrates SSIS packages from SQL Server databases to Azure SQL Database Managed Instance.
class const MigrateSsisTaskProperties({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Task input
  final pulumi.Input<MigrateSsisTaskInput?>? input,

  /// Task type.
  /// Expected value is 'Migrate.Ssis'.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateSsisTaskInput,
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
        MigrateSsisTaskInput.fromMap,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
