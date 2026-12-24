// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_launch_template_parameters.dart';

/// A request to launch a template.
class const GoogleCloudDatapipelinesV1LaunchTemplateRequest({
  /// A Cloud Storage path to the template from which to create the job. Must be a valid Cloud Storage URL, beginning with 'gs://'.
  final pulumi.Input<String?>? gcsPath,

  /// The parameters of the template to launch. This should be part of the body of the POST request.
  final pulumi.Input<GoogleCloudDatapipelinesV1LaunchTemplateParameters?>?
  launchParameters,

  /// The [regional endpoint] (https://cloud.google.com/dataflow/docs/concepts/regional-endpoints) to which to direct the request.
  final pulumi.Input<String?>? location,

  /// The ID of the Cloud Platform project that the job belongs to.
  required final pulumi.Input<String> project,

  /// If true, the request is validated but not actually executed. Defaults to false.
  final pulumi.Input<bool?>? validateOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcsPath': ?gcsPath,
      'launchParameters':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatapipelinesV1LaunchTemplateParameters,
            Map<String, dynamic>
          >(launchParameters, (value) => value.toMap()),
      'location': ?location,
      'project': project,
      'validateOnly': ?validateOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsPath: pulumi.decodeOptionalInput(map['gcsPath'], pulumi.decodeString),
      launchParameters: pulumi.decodeOptionalObjectInput(
        map['launchParameters'],
        GoogleCloudDatapipelinesV1LaunchTemplateParameters.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      validateOnly: pulumi.decodeOptionalInput(
        map['validateOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
