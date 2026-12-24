// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_nas_job_output_multi_trial_job_output_response.dart';

/// Represents a uCAIP NasJob output.
class const GoogleCloudAiplatformV1beta1NasJobOutputResponse({
  /// The output of this multi-trial Neural Architecture Search (NAS) job.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1NasJobOutputMultiTrialJobOutputResponse
  >
  multiTrialJobOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiTrialJobOutput':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1NasJobOutputMultiTrialJobOutputResponse,
            Map<String, dynamic>
          >(multiTrialJobOutput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiTrialJobOutput: pulumi.decodeObjectInput(
        map['multiTrialJobOutput'],
        GoogleCloudAiplatformV1beta1NasJobOutputMultiTrialJobOutputResponse
            .fromMap,
      ),
    );
  }
}
