// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_study_config_metric_spec_goal.dart';

/// Represents a metric to optimize.
class const GoogleCloudMlV1StudyConfigMetricSpec({
  /// The optimization goal of the metric.
  required final pulumi.Input<GoogleCloudMlV1StudyConfigMetricSpecGoal> goal,

  /// The name of the metric.
  required final pulumi.Input<String> metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goal':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1StudyConfigMetricSpecGoal,
            String
          >(goal, (value) => value.wireValue),
      'metric': metric,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goal: pulumi.decodeEnumInput(
        map['goal'],
        GoogleCloudMlV1StudyConfigMetricSpecGoal.fromValue,
      ),
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
    );
  }
}
