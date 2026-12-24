// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_flex_template_runtime_environment.dart';

/// Launch Flex Template parameter.
class const GoogleCloudDatapipelinesV1LaunchFlexTemplateParameter({
  /// Cloud Storage path to a file with a JSON-serialized ContainerSpec as content.
  final pulumi.Input<String?>? containerSpecGcsPath,

  /// The runtime environment for the Flex Template job.
  final pulumi.Input<GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironment?>?
  environment,

  /// The job name to use for the created job. For an update job request, the job name should be the same as the existing running job.
  required final pulumi.Input<String> jobName,

  /// Launch options for this Flex Template job. This is a common set of options across languages and templates. This should not be used to pass job parameters.
  final pulumi.Input<Map<String, String>?>? launchOptions,

  /// The parameters for the Flex Template. Example: `{"num_workers":"5"}`
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Use this to pass transform name mappings for streaming update jobs. Example: `{"oldTransformName":"newTransformName",...}`
  final pulumi.Input<Map<String, String>?>? transformNameMappings,

  /// Set this to true if you are sending a request to update a running streaming job. When set, the job name should be the same as the running job.
  final pulumi.Input<bool?>? update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerSpecGcsPath': ?containerSpecGcsPath,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'jobName': jobName,
      'launchOptions': ?launchOptions,
      'parameters': ?parameters,
      'transformNameMappings': ?transformNameMappings,
      'update': ?update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerSpecGcsPath: pulumi.decodeOptionalInput(
        map['containerSpecGcsPath'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        GoogleCloudDatapipelinesV1FlexTemplateRuntimeEnvironment.fromMap,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      launchOptions: pulumi.decodeOptionalInput(
        map['launchOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transformNameMappings: pulumi.decodeOptionalInput(
        map['transformNameMappings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      update: pulumi.decodeOptionalInput(map['update'], pulumi.decodeBool),
    );
  }
}
