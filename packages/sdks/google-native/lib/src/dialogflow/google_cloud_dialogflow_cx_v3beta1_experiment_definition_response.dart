// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_version_variants_response.dart';

/// Definition of the experiment.
class const GoogleCloudDialogflowCxV3beta1ExperimentDefinitionResponse({
  /// The condition defines which subset of sessions are selected for this experiment. If not specified, all sessions are eligible. E.g. "query_input.language_code=en" See the [conditions reference](https://cloud.google.com/dialogflow/cx/docs/reference/condition).
  required final pulumi.Input<String> condition,

  /// The flow versions as the variants of this experiment.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1VersionVariantsResponse
  >
  versionVariants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
      'versionVariants':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1VersionVariantsResponse,
            Map<String, dynamic>
          >(versionVariants, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      versionVariants: pulumi.decodeObjectInput(
        map['versionVariants'],
        GoogleCloudDialogflowCxV3beta1VersionVariantsResponse.fromMap,
      ),
    );
  }
}
