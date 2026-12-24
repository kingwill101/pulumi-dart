// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_version_variants.dart';

/// Definition of the experiment.
class const GoogleCloudDialogflowCxV3beta1ExperimentDefinition({
  /// The condition defines which subset of sessions are selected for this experiment. If not specified, all sessions are eligible. E.g. "query_input.language_code=en" See the [conditions reference](https://cloud.google.com/dialogflow/cx/docs/reference/condition).
  final pulumi.Input<String?>? condition,

  /// The flow versions as the variants of this experiment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1VersionVariants?>?
  versionVariants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'versionVariants':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1VersionVariants,
            Map<String, dynamic>
          >(versionVariants, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      versionVariants: pulumi.decodeOptionalObjectInput(
        map['versionVariants'],
        GoogleCloudDialogflowCxV3beta1VersionVariants.fromMap,
      ),
    );
  }
}
