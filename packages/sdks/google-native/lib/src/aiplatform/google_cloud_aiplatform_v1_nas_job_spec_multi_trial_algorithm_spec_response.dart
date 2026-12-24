// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_metric_spec_response.dart';
import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_search_trial_spec_response.dart';
import 'google_cloud_aiplatform_v1_nas_job_spec_multi_trial_algorithm_spec_train_trial_spec_response.dart';

/// The spec of multi-trial Neural Architecture Search (NAS).
class const GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecResponse({
  /// Metric specs for the NAS job. Validation for this field is done at `multi_trial_algorithm_spec` field.
  required final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpecResponse
  >
  metric,

  /// The multi-trial Neural Architecture Search (NAS) algorithm type. Defaults to `REINFORCEMENT_LEARNING`.
  required final pulumi.Input<String> multiTrialAlgorithm,

  /// Spec for search trials.
  required final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpecResponse
  >
  searchTrialSpec,

  /// Spec for train trials. Top N [TrainTrialSpec.max_parallel_trial_count] search trials will be trained for every M [TrainTrialSpec.frequency] trials searched.
  required final pulumi.Input<
    GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpecResponse
  >
  trainTrialSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpecResponse,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'multiTrialAlgorithm': multiTrialAlgorithm,
      'searchTrialSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpecResponse,
            Map<String, dynamic>
          >(searchTrialSpec, (value) => value.toMap()),
      'trainTrialSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpecResponse,
            Map<String, dynamic>
          >(trainTrialSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeObjectInput(
        map['metric'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpecResponse
            .fromMap,
      ),
      multiTrialAlgorithm: pulumi.decodeInput(
        map['multiTrialAlgorithm'],
        pulumi.decodeString,
      ),
      searchTrialSpec: pulumi.decodeObjectInput(
        map['searchTrialSpec'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpecResponse
            .fromMap,
      ),
      trainTrialSpec: pulumi.decodeObjectInput(
        map['trainTrialSpec'],
        GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpecResponse
            .fromMap,
      ),
    );
  }
}
