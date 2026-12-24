// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_metric_spec.dart';
import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_multi_trial_algorithm.dart';
import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_search_trial_spec.dart';
import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_train_trial_spec.dart';

/// The spec of multi-trial Neural Architecture Search (NAS).
class const GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec({
  /// Metric specs for the NAS job. Validation for this field is done at `multi_trial_algorithm_spec` field.
  final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec?
  >?
  metric,

  /// The multi-trial Neural Architecture Search (NAS) algorithm type. Defaults to `REINFORCEMENT_LEARNING`.
  final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMultiTrialAlgorithm?
  >?
  multiTrialAlgorithm,

  /// Spec for search trials.
  required final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec
  >
  searchTrialSpec,

  /// Spec for train trials. Top N [TrainTrialSpec.max_parallel_trial_count] search trials will be trained for every M [TrainTrialSpec.frequency] trials searched.
  final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec?
  >?
  trainTrialSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'multiTrialAlgorithm':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMultiTrialAlgorithm,
            String
          >(multiTrialAlgorithm, (value) => value.wireValue),
      'searchTrialSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec,
            Map<String, dynamic>
          >(searchTrialSpec, (value) => value.toMap()),
      'trainTrialSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec,
            Map<String, dynamic>
          >(trainTrialSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeOptionalObjectInput(
        map['metric'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec
            .fromMap,
      ),
      multiTrialAlgorithm: pulumi.decodeEnumOptionalInput(
        map['multiTrialAlgorithm'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMultiTrialAlgorithm
            .fromValue,
      ),
      searchTrialSpec: pulumi.decodeObjectInput(
        map['searchTrialSpec'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec
            .fromMap,
      ),
      trainTrialSpec: pulumi.decodeOptionalObjectInput(
        map['trainTrialSpec'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec
            .fromMap,
      ),
    );
  }
}
