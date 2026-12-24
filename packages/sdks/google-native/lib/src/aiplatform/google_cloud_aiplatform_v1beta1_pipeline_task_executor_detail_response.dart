// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_pipeline_task_executor_detail_container_detail_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_task_executor_detail_custom_job_detail_response.dart';

/// The runtime detail of a pipeline executor.
class const GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailResponse({
  /// The detailed info for a container executor.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailContainerDetailResponse
  >
  containerDetail,

  /// The detailed info for a custom job executor.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailCustomJobDetailResponse
  >
  customJobDetail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerDetail':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailContainerDetailResponse,
            Map<String, dynamic>
          >(containerDetail, (value) => value.toMap()),
      'customJobDetail':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailCustomJobDetailResponse,
            Map<String, dynamic>
          >(customJobDetail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerDetail: pulumi.decodeObjectInput(
        map['containerDetail'],
        GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailContainerDetailResponse
            .fromMap,
      ),
      customJobDetail: pulumi.decodeObjectInput(
        map['customJobDetail'],
        GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailCustomJobDetailResponse
            .fromMap,
      ),
    );
  }
}
