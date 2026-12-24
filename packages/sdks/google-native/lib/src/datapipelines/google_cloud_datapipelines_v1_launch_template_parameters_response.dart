// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_runtime_environment_response.dart';

/// Parameters to provide to the template being launched.
class const GoogleCloudDatapipelinesV1LaunchTemplateParametersResponse({
  /// The runtime environment for the job.
  required final pulumi.Input<
    GoogleCloudDatapipelinesV1RuntimeEnvironmentResponse
  >
  environment,

  /// The job name to use for the created job.
  required final pulumi.Input<String> jobName,

  /// The runtime parameters to pass to the job.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Map of transform name prefixes of the job to be replaced to the corresponding name prefixes of the new job. Only applicable when updating a pipeline.
  required final pulumi.Input<Map<String, String>> transformNameMapping,

  /// If set, replace the existing pipeline with the name specified by jobName with this pipeline, preserving state.
  required final pulumi.Input<bool> update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment':
          pulumi.Input.mapInputValue<
            GoogleCloudDatapipelinesV1RuntimeEnvironmentResponse,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'jobName': jobName,
      'parameters': parameters,
      'transformNameMapping': transformNameMapping,
      'update': update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeObjectInput(
        map['environment'],
        GoogleCloudDatapipelinesV1RuntimeEnvironmentResponse.fromMap,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transformNameMapping: pulumi.decodeInput(
        map['transformNameMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      update: pulumi.decodeInput(map['update'], pulumi.decodeBool),
    );
  }
}
