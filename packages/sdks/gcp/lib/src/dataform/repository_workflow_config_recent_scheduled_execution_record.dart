// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_workflow_config_recent_scheduled_execution_record_error_status.dart';

class const RepositoryWorkflowConfigRecentScheduledExecutionRecord({
  /// (Output)
  /// The error status encountered upon this attempt to create the workflow invocation, if the attempt was unsuccessful.
  /// Structure is documented below.
  final pulumi.Input<
    List<RepositoryWorkflowConfigRecentScheduledExecutionRecordErrorStatus>?
  >?
  errorStatuses,

  /// (Output)
  /// The timestamp of this workflow attempt.
  final pulumi.Input<String?>? executionTime,

  /// (Output)
  /// The name of the created workflow invocation, if one was successfully created. In the format projects/*/locations/*/repositories/*/workflowInvocations/*.
  final pulumi.Input<String?>? workflowInvocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RepositoryWorkflowConfigRecentScheduledExecutionRecordErrorStatus
            >,
            List<Map<String, dynamic>>
          >(
            errorStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryWorkflowConfigRecentScheduledExecutionRecordErrorStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionTime': ?executionTime,
      'workflowInvocation': ?workflowInvocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorStatuses: pulumi.decodeOptionalInput(
        map['errorStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryWorkflowConfigRecentScheduledExecutionRecordErrorStatus
              .fromMap,
        ),
      ),
      executionTime: pulumi.decodeOptionalInput(
        map['executionTime'],
        pulumi.decodeString,
      ),
      workflowInvocation: pulumi.decodeOptionalInput(
        map['workflowInvocation'],
        pulumi.decodeString,
      ),
    );
  }
}
