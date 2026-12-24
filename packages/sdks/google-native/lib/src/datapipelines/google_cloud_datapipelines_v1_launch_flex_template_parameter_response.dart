// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_flex_template_runtime_environment_response.dart';

/// Launch Flex Template parameter.
class const GoogleCloudDatapipelinesV1LaunchFlexTemplateParameterResponse({
  /// Cloud Storage path to a file with a JSON-serialized ContainerSpec as content.
  required final pulumi.Input<String> containerSpecGcsPath,

  /// The runtime environment for the Flex Template job.
  required final pulumi.Input<
    GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironmentResponse
  >
  environment,

  /// The job name to use for the created job. For an update job request, the job name should be the same as the existing running job.
  required final pulumi.Input<String> jobName,

  /// Launch options for this Flex Template job. This is a common set of options across languages and templates. This should not be used to pass job parameters.
  required final pulumi.Input<Map<String, String>> launchOptions,

  /// The parameters for the Flex Template. Example: `{"num_workers":"5"}`
  required final pulumi.Input<Map<String, String>> parameters,

  /// Use this to pass transform name mappings for streaming update jobs. Example: `{"oldTransformName":"newTransformName",...}`
  required final pulumi.Input<Map<String, String>> transformNameMappings,

  /// Set this to true if you are sending a request to update a running streaming job. When set, the job name should be the same as the running job.
  required final pulumi.Input<bool> update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerSpecGcsPath': containerSpecGcsPath,
      'environment':
          pulumi.Input.mapInputValue<
            GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironmentResponse,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'jobName': jobName,
      'launchOptions': launchOptions,
      'parameters': parameters,
      'transformNameMappings': transformNameMappings,
      'update': update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerSpecGcsPath: pulumi.decodeInput(
        map['containerSpecGcsPath'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeObjectInput(
        map['environment'],
        GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironmentResponse
            .fromMap,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      launchOptions: pulumi.decodeInput(
        map['launchOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transformNameMappings: pulumi.decodeInput(
        map['transformNameMappings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      update: pulumi.decodeInput(map['update'], pulumi.decodeBool),
    );
  }
}
