// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_task_assignment_execution_context.dart';
import 'storage_task_assignment_report.dart';

/// Properties of the storage task assignment.
class const StorageTaskAssignmentProperties({
  /// Text that describes the purpose of the storage task assignment
  required final pulumi.Input<String> description,

  /// Whether the storage task assignment is enabled or not
  required final pulumi.Input<bool> enabled,

  /// The storage task assignment execution context
  required final pulumi.Input<StorageTaskAssignmentExecutionContext>
  executionContext,

  /// The storage task assignment report
  required final pulumi.Input<StorageTaskAssignmentReport> report,

  /// Id of the corresponding storage task
  required final pulumi.Input<String> taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'enabled': enabled,
      'executionContext':
          pulumi.Input.mapInputValue<
            StorageTaskAssignmentExecutionContext,
            Map<String, dynamic>
          >(executionContext, (value) => value.toMap()),
      'report':
          pulumi.Input.mapInputValue<
            StorageTaskAssignmentReport,
            Map<String, dynamic>
          >(report, (value) => value.toMap()),
      'taskId': taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      executionContext: pulumi.decodeObjectInput(
        map['executionContext'],
        StorageTaskAssignmentExecutionContext.fromMap,
      ),
      report: pulumi.decodeObjectInput(
        map['report'],
        StorageTaskAssignmentReport.fromMap,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
    );
  }
}
