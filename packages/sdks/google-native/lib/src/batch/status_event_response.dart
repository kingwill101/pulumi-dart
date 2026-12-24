// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_execution_response.dart';

/// Status event
class const StatusEventResponse({
  /// Description of the event.
  required final pulumi.Input<String> description,

  /// The time this event occurred.
  required final pulumi.Input<String> eventTime,

  /// Task Execution
  required final pulumi.Input<TaskExecutionResponse> taskExecution,

  /// Task State
  required final pulumi.Input<String> taskState,

  /// Type of the event.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'eventTime': eventTime,
      'taskExecution':
          pulumi.Input.mapInputValue<
            TaskExecutionResponse,
            Map<String, dynamic>
          >(taskExecution, (value) => value.toMap()),
      'taskState': taskState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      eventTime: pulumi.decodeInput(map['eventTime'], pulumi.decodeString),
      taskExecution: pulumi.decodeObjectInput(
        map['taskExecution'],
        TaskExecutionResponse.fromMap,
      ),
      taskState: pulumi.decodeInput(map['taskState'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
