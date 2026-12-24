// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_context_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_task_detail_response.dart';

/// The runtime detail of PipelineJob.
class const GoogleCloudAiplatformV1beta1PipelineJobDetailResponse({
  /// The context of the pipeline.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1ContextResponse>
  pipelineContext,

  /// The context of the current pipeline run.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1ContextResponse>
  pipelineRunContext,

  /// The runtime details of the tasks under the pipeline.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1PipelineTaskDetailResponse>
  >
  taskDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineContext':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ContextResponse,
            Map<String, dynamic>
          >(pipelineContext, (value) => value.toMap()),
      'pipelineRunContext':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ContextResponse,
            Map<String, dynamic>
          >(pipelineRunContext, (value) => value.toMap()),
      'taskDetails':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1PipelineTaskDetailResponse>,
            List<Map<String, dynamic>>
          >(
            taskDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1PipelineTaskDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineContext: pulumi.decodeObjectInput(
        map['pipelineContext'],
        GoogleCloudAiplatformV1beta1ContextResponse.fromMap,
      ),
      pipelineRunContext: pulumi.decodeObjectInput(
        map['pipelineRunContext'],
        GoogleCloudAiplatformV1beta1ContextResponse.fromMap,
      ),
      taskDetails: pulumi.decodeInput(
        map['taskDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1PipelineTaskDetailResponse.fromMap,
        ),
      ),
    );
  }
}
