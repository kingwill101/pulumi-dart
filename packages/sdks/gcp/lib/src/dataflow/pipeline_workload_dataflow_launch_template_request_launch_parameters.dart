// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_workload_dataflow_launch_template_request_launch_parameters_environment.dart';

class const PipelineWorkloadDataflowLaunchTemplateRequestLaunchParameters({
  /// The runtime environment for the job.
  /// https://cloud.google.com/dataflow/docs/reference/data-pipelines/rest/v1/projects.locations.pipelines#RuntimeEnvironment
  /// Structure is documented below.
  final pulumi.Input<
    PipelineWorkloadDataflowLaunchTemplateRequestLaunchParametersEnvironment?
  >?
  environment,

  /// The job name to use for the created job.
  required final pulumi.Input<String> jobName,

  /// The runtime parameters to pass to the job.
  /// 'An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.'
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Map of transform name prefixes of the job to be replaced to the corresponding name prefixes of the new job. Only applicable when updating a pipeline.
  /// 'An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.'
  final pulumi.Input<Map<String, String>?>? transformNameMapping,

  /// If set, replace the existing pipeline with the name specified by jobName with this pipeline, preserving state.
  final pulumi.Input<bool?>? update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineWorkloadDataflowLaunchTemplateRequestLaunchParametersEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'jobName': jobName,
      'parameters': ?parameters,
      'transformNameMapping': ?transformNameMapping,
      'update': ?update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        PipelineWorkloadDataflowLaunchTemplateRequestLaunchParametersEnvironment
            .fromMap,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transformNameMapping: pulumi.decodeOptionalInput(
        map['transformNameMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      update: pulumi.decodeOptionalInput(map['update'], pulumi.decodeBool),
    );
  }
}
