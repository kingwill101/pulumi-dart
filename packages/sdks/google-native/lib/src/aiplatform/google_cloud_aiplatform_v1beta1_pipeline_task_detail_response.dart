// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_execution_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_task_detail_pipeline_task_status_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_task_executor_detail_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// The runtime detail of a task execution.
class const GoogleCloudAiplatformV1beta1PipelineTaskDetailResponse({
  /// Task create time.
  required final pulumi.Input<String> createTime,

  /// Task end time.
  required final pulumi.Input<String> endTime,

  /// The error that occurred during task execution. Only populated when the task's state is FAILED or CANCELLED.
  required final pulumi.Input<GoogleRpcStatusResponseAiplatformV1beta1> error,

  /// The execution metadata of the task.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1ExecutionResponse>
  execution,

  /// The detailed execution info.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailResponse
  >
  executorDetail,

  /// The runtime input artifacts of the task.
  required final pulumi.Input<Map<String, String>> inputs,

  /// The runtime output artifacts of the task.
  required final pulumi.Input<Map<String, String>> outputs,

  /// The id of the parent task if the task is within a component scope. Empty if the task is at the root level.
  required final pulumi.Input<String> parentTaskId,

  /// A list of task status. This field keeps a record of task status evolving over time.
  required final pulumi.Input<
    List<
      GoogleCloudAiplatformV1beta1PipelineTaskDetailPipelineTaskStatusResponse
    >
  >
  pipelineTaskStatus,

  /// Task start time.
  required final pulumi.Input<String> startTime,

  /// State of the task.
  required final pulumi.Input<String> state,

  /// The system generated ID of the task.
  required final pulumi.Input<String> taskId,

  /// The user specified name of the task that is defined in pipeline_spec.
  required final pulumi.Input<String> taskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'endTime': endTime,
      'error':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponseAiplatformV1beta1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'execution':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ExecutionResponse,
            Map<String, dynamic>
          >(execution, (value) => value.toMap()),
      'executorDetail':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailResponse,
            Map<String, dynamic>
          >(executorDetail, (value) => value.toMap()),
      'inputs': inputs,
      'outputs': outputs,
      'parentTaskId': parentTaskId,
      'pipelineTaskStatus':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudAiplatformV1beta1PipelineTaskDetailPipelineTaskStatusResponse
            >,
            List<Map<String, dynamic>>
          >(
            pipelineTaskStatus,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1PipelineTaskDetailPipelineTaskStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': startTime,
      'state': state,
      'taskId': taskId,
      'taskName': taskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      execution: pulumi.decodeObjectInput(
        map['execution'],
        GoogleCloudAiplatformV1beta1ExecutionResponse.fromMap,
      ),
      executorDetail: pulumi.decodeObjectInput(
        map['executorDetail'],
        GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailResponse.fromMap,
      ),
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      outputs: pulumi.decodeInput(
        map['outputs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parentTaskId: pulumi.decodeInput(
        map['parentTaskId'],
        pulumi.decodeString,
      ),
      pipelineTaskStatus: pulumi.decodeInput(
        map['pipelineTaskStatus'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1PipelineTaskDetailPipelineTaskStatusResponse
              .fromMap,
        ),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
      taskName: pulumi.decodeInput(map['taskName'], pulumi.decodeString),
    );
  }
}
