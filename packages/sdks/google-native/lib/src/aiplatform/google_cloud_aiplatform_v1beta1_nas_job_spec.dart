// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_nas_job_spec_multi_trial_algorithm_spec.dart';

/// Represents the spec of a NasJob.
class const GoogleCloudAiplatformV1beta1NasJobSpec({
  /// The spec of multi-trial algorithms.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpec?
  >?
  multiTrialAlgorithmSpec,

  /// The ID of the existing NasJob in the same Project and Location which will be used to resume search. search_space_spec and nas_algorithm_spec are obtained from previous NasJob hence should not provide them again for this NasJob.
  final pulumi.Input<String?>? resumeNasJobId,

  /// It defines the search space for Neural Architecture Search (NAS).
  final pulumi.Input<String?>? searchSpaceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiTrialAlgorithmSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpec,
            Map<String, dynamic>
          >(multiTrialAlgorithmSpec, (value) => value.toMap()),
      'resumeNasJobId': ?resumeNasJobId,
      'searchSpaceSpec': ?searchSpaceSpec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiTrialAlgorithmSpec: pulumi.decodeOptionalObjectInput(
        map['multiTrialAlgorithmSpec'],
        GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpec.fromMap,
      ),
      resumeNasJobId: pulumi.decodeOptionalInput(
        map['resumeNasJobId'],
        pulumi.decodeString,
      ),
      searchSpaceSpec: pulumi.decodeOptionalInput(
        map['searchSpaceSpec'],
        pulumi.decodeString,
      ),
    );
  }
}
