// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_runtime_environment.dart';

/// Parameters to provide to the template being launched.
class const GoogleCloudDatapipelinesV1LaunchTemplateParameters({
  /// The runtime environment for the job.
  final pulumi.Input<GoogleCloudDatapipelinesV1RuntimeEnvironment?>?
  environment,

  /// The job name to use for the created job.
  required final pulumi.Input<String> jobName,

  /// The runtime parameters to pass to the job.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Map of transform name prefixes of the job to be replaced to the corresponding name prefixes of the new job. Only applicable when updating a pipeline.
  final pulumi.Input<Map<String, String>?>? transformNameMapping,

  /// If set, replace the existing pipeline with the name specified by jobName with this pipeline, preserving state.
  final pulumi.Input<bool?>? update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatapipelinesV1RuntimeEnvironment,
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
        GoogleCloudDatapipelinesV1RuntimeEnvironment.fromMap,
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
