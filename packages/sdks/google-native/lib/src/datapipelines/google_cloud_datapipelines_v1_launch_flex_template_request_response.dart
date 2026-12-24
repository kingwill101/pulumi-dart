// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_launch_flex_template_parameter_response.dart';

/// A request to launch a Dataflow job from a Flex Template.
class const GoogleCloudDatapipelinesV1LaunchFlexTemplateRequestResponse({
  /// Parameter to launch a job from a Flex Template.
  required final pulumi.Input<
    GoogleCloudDatapipelinesV1LaunchFlexTemplateParameterResponse
  >
  launchParameter,

  /// The [regional endpoint] (https://cloud.google.com/dataflow/docs/concepts/regional-endpoints) to which to direct the request. For example, `us-central1`, `us-west1`.
  required final pulumi.Input<String> location,

  /// The ID of the Cloud Platform project that the job belongs to.
  required final pulumi.Input<String> project,

  /// If true, the request is validated but not actually executed. Defaults to false.
  required final pulumi.Input<bool> validateOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchParameter':
          pulumi.Input.mapInputValue<
            GoogleCloudDatapipelinesV1LaunchFlexTemplateParameterResponse,
            Map<String, dynamic>
          >(launchParameter, (value) => value.toMap()),
      'location': location,
      'project': project,
      'validateOnly': validateOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchParameter: pulumi.decodeObjectInput(
        map['launchParameter'],
        GoogleCloudDatapipelinesV1LaunchFlexTemplateParameterResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      validateOnly: pulumi.decodeInput(map['validateOnly'], pulumi.decodeBool),
    );
  }
}
