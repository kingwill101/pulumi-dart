// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_pipeline_job_response.dart';

/// Request message for PipelineService.CreatePipelineJob.
class const GoogleCloudAiplatformV1beta1CreatePipelineJobRequestResponse({
  /// The resource name of the Location to create the PipelineJob in. Format: `projects/{project}/locations/{location}`
  required final pulumi.Input<String> parent,

  /// The PipelineJob to create.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1PipelineJobResponse>
  pipelineJob,

  /// The ID to use for the PipelineJob, which will become the final component of the PipelineJob name. If not provided, an ID will be automatically generated. This value should be less than 128 characters, and valid characters are `/a-z-/`.
  required final pulumi.Input<String> pipelineJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parent': parent,
      'pipelineJob':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineJobResponse,
            Map<String, dynamic>
          >(pipelineJob, (value) => value.toMap()),
      'pipelineJobId': pipelineJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      pipelineJob: pulumi.decodeObjectInput(
        map['pipelineJob'],
        GoogleCloudAiplatformV1beta1PipelineJobResponse.fromMap,
      ),
      pipelineJobId: pulumi.decodeInput(
        map['pipelineJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
