// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'message_new_job_state.dart';
import 'message_new_task_state.dart';
import 'message_type.dart';

/// Message details. Describe the conditions under which messages will be sent. If no attribute is defined, no message will be sent by default. One message should specify either the job or the task level attributes, but not both. For example, job level: JOB_STATE_CHANGED and/or a specified new_job_state; task level: TASK_STATE_CHANGED and/or a specified new_task_state.
class const Message({
  /// The new job state.
  final pulumi.Input<MessageNewJobState?>? newJobState,

  /// The new task state.
  final pulumi.Input<MessageNewTaskState?>? newTaskState,

  /// The message type.
  final pulumi.Input<MessageType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newJobState':
          ?pulumi.Input.mapOptionalInputValue<MessageNewJobState, String>(
            newJobState,
            (value) => value.wireValue,
          ),
      'newTaskState':
          ?pulumi.Input.mapOptionalInputValue<MessageNewTaskState, String>(
            newTaskState,
            (value) => value.wireValue,
          ),
      'type': ?pulumi.Input.mapOptionalInputValue<MessageType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newJobState: pulumi.decodeEnumOptionalInput(
        map['newJobState'],
        MessageNewJobState.fromValue,
      ),
      newTaskState: pulumi.decodeEnumOptionalInput(
        map['newTaskState'],
        MessageNewTaskState.fromValue,
      ),
      type: pulumi.decodeEnumOptionalInput(map['type'], MessageType.fromValue),
    );
  }
}
