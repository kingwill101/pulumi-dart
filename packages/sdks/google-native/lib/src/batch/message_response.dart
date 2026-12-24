// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message details. Describe the conditions under which messages will be sent. If no attribute is defined, no message will be sent by default. One message should specify either the job or the task level attributes, but not both. For example, job level: JOB_STATE_CHANGED and/or a specified new_job_state; task level: TASK_STATE_CHANGED and/or a specified new_task_state.
class const MessageResponse({
  /// The new job state.
  required final pulumi.Input<String> newJobState,

  /// The new task state.
  required final pulumi.Input<String> newTaskState,

  /// The message type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newJobState': newJobState,
      'newTaskState': newTaskState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newJobState: pulumi.decodeInput(map['newJobState'], pulumi.decodeString),
      newTaskState: pulumi.decodeInput(
        map['newTaskState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
