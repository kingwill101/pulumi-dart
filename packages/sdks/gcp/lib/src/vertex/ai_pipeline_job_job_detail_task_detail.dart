// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_pipeline_job_job_detail_task_detail_error.dart';

class const AiPipelineJobJobDetailTaskDetail({
  /// (Output)
  /// Task create time.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Task end time.
  final pulumi.Input<String?>? endTime,

  /// (Output)
  /// The error that occurred during task execution. Only populated when the task's state is FAILED or CANCELLED.
  /// Structure is documented below.
  final pulumi.Input<List<AiPipelineJobJobDetailTaskDetailError>?>? errors,

  /// (Output)
  /// The id of the parent task if the task is within a component scope. Empty if the task is at the root level.
  final pulumi.Input<String?>? parentTaskId,

  /// (Output)
  /// Task start time.
  final pulumi.Input<String?>? startTime,

  /// (Output)
  /// The detailed state of the task.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// The system generated ID of the task.
  final pulumi.Input<String?>? taskId,

  /// (Output)
  /// The user specified name of the task that is defined in pipeline_spec.
  final pulumi.Input<String?>? taskName,

  /// (Output)
  /// The unique name of a task.
  final pulumi.Input<String?>? taskUniqueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'endTime': ?endTime,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPipelineJobJobDetailTaskDetailError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  AiPipelineJobJobDetailTaskDetailError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentTaskId': ?parentTaskId,
      'startTime': ?startTime,
      'state': ?state,
      'taskId': ?taskId,
      'taskName': ?taskName,
      'taskUniqueName': ?taskUniqueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          AiPipelineJobJobDetailTaskDetailError.fromMap,
        ),
      ),
      parentTaskId: pulumi.decodeOptionalInput(
        map['parentTaskId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskName: pulumi.decodeOptionalInput(
        map['taskName'],
        pulumi.decodeString,
      ),
      taskUniqueName: pulumi.decodeOptionalInput(
        map['taskUniqueName'],
        pulumi.decodeString,
      ),
    );
  }
}
