// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_nas_job_spec_multi_trial_algorithm_spec_response.dart';

/// Represents the spec of a NasJob.
class const GoogleCloudAiplatformV1beta1NasJobSpecResponse({
  /// The spec of multi-trial algorithms.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecResponse
  >
  multiTrialAlgorithmSpec,

  /// The ID of the existing NasJob in the same Project and Location which will be used to resume search. search_space_spec and nas_algorithm_spec are obtained from previous NasJob hence should not provide them again for this NasJob.
  required final pulumi.Input<String> resumeNasJobId,

  /// It defines the search space for Neural Architecture Search (NAS).
  required final pulumi.Input<String> searchSpaceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiTrialAlgorithmSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecResponse,
            Map<String, dynamic>
          >(multiTrialAlgorithmSpec, (value) => value.toMap()),
      'resumeNasJobId': resumeNasJobId,
      'searchSpaceSpec': searchSpaceSpec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiTrialAlgorithmSpec: pulumi.decodeObjectInput(
        map['multiTrialAlgorithmSpec'],
        GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecResponse
            .fromMap,
      ),
      resumeNasJobId: pulumi.decodeInput(
        map['resumeNasJobId'],
        pulumi.decodeString,
      ),
      searchSpaceSpec: pulumi.decodeInput(
        map['searchSpaceSpec'],
        pulumi.decodeString,
      ),
    );
  }
}
