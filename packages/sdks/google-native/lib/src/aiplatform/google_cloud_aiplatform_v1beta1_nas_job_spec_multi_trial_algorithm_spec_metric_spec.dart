// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_nas_job_spec_multi_trial_algorithm_spec_metric_spec_goal.dart';

/// Represents a metric to optimize.
class const GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpec({
  /// The optimization goal of the metric.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecGoal
  >
  goal,

  /// The ID of the metric. Must not contain whitespaces.
  required final pulumi.Input<String> metricId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goal':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecGoal,
            String
          >(goal, (value) => value.wireValue),
      'metricId': metricId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goal: pulumi.decodeEnumInput(
        map['goal'],
        GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecGoal
            .fromValue,
      ),
      metricId: pulumi.decodeInput(map['metricId'], pulumi.decodeString),
    );
  }
}
