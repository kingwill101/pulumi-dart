// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_launch_template_parameters_response.dart';

/// A request to launch a template.
class const GoogleCloudDatapipelinesV1LaunchTemplateRequestResponse({
  /// A Cloud Storage path to the template from which to create the job. Must be a valid Cloud Storage URL, beginning with 'gs://'.
  required final pulumi.Input<String> gcsPath,

  /// The parameters of the template to launch. This should be part of the body of the POST request.
  required final pulumi.Input<
    GoogleCloudDatapipelinesV1LaunchTemplateParametersResponse
  >
  launchParameters,

  /// The [regional endpoint] (https://cloud.google.com/dataflow/docs/concepts/regional-endpoints) to which to direct the request.
  required final pulumi.Input<String> location,

  /// The ID of the Cloud Platform project that the job belongs to.
  required final pulumi.Input<String> project,

  /// If true, the request is validated but not actually executed. Defaults to false.
  required final pulumi.Input<bool> validateOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcsPath': gcsPath,
      'launchParameters':
          pulumi.Input.mapInputValue<
            GoogleCloudDatapipelinesV1LaunchTemplateParametersResponse,
            Map<String, dynamic>
          >(launchParameters, (value) => value.toMap()),
      'location': location,
      'project': project,
      'validateOnly': validateOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsPath: pulumi.decodeInput(map['gcsPath'], pulumi.decodeString),
      launchParameters: pulumi.decodeObjectInput(
        map['launchParameters'],
        GoogleCloudDatapipelinesV1LaunchTemplateParametersResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      validateOnly: pulumi.decodeInput(map['validateOnly'], pulumi.decodeBool),
    );
  }
}
