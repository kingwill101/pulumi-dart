// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_create_pipeline_job_request_pipeline_job.dart';

class const ScheduleCreatePipelineJobRequest({
  /// The resource name of the Location to create the PipelineJob in. Format: `projects/{project}/locations/{location}`
  final pulumi.Input<String?>? parent,

  /// An instance of a machine learning PipelineJob.
  /// Structure is documented below.
  required final pulumi.Input<ScheduleCreatePipelineJobRequestPipelineJob>
  pipelineJob,

  /// (Output)
  /// The ID to use for the PipelineJob, which will become the final component of the PipelineJob name. If not provided, an ID will be automatically generated. This value should be less than 128 characters, and valid characters are `/a-z-/`.
  final pulumi.Input<String?>? pipelineJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parent': ?parent,
      'pipelineJob':
          pulumi.Input.mapInputValue<
            ScheduleCreatePipelineJobRequestPipelineJob,
            Map<String, dynamic>
          >(pipelineJob, (value) => value.toMap()),
      'pipelineJobId': ?pipelineJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      pipelineJob: pulumi.decodeObjectInput(
        map['pipelineJob'],
        ScheduleCreatePipelineJobRequestPipelineJob.fromMap,
      ),
      pipelineJobId: pulumi.decodeOptionalInput(
        map['pipelineJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
