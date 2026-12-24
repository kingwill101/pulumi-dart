// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_custom_job_spec_response.dart';

/// Represent spec for train trials.
class const GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpecResponse({
  /// Frequency of search trials to start train stage. Top N [TrainTrialSpec.max_parallel_trial_count] search trials will be trained for every M [TrainTrialSpec.frequency] trials searched.
  required final pulumi.Input<int> frequency,

  /// The maximum number of trials to run in parallel.
  required final pulumi.Input<int> maxParallelTrialCount,

  /// The spec of a train trial job. The same spec applies to all train trials.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1CustomJobSpecResponse>
  trainTrialJobSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': frequency,
      'maxParallelTrialCount': maxParallelTrialCount,
      'trainTrialJobSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1CustomJobSpecResponse,
            Map<String, dynamic>
          >(trainTrialJobSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeInt),
      maxParallelTrialCount: pulumi.decodeInput(
        map['maxParallelTrialCount'],
        pulumi.decodeInt,
      ),
      trainTrialJobSpec: pulumi.decodeObjectInput(
        map['trainTrialJobSpec'],
        GoogleCloudAiplatformV1beta1CustomJobSpecResponse.fromMap,
      ),
    );
  }
}
