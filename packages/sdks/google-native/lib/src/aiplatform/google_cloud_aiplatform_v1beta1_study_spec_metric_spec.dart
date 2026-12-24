// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_study_spec_metric_spec_goal.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec_metric_spec_safety_metric_config.dart';

/// Represents a metric to optimize.
class const GoogleCloudAiplatformV1beta1StudySpecMetricSpec({
  /// The optimization goal of the metric.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1StudySpecMetricSpecGoal
  >
  goal,

  /// The ID of the metric. Must not contain whitespaces and must be unique amongst all MetricSpecs.
  required final pulumi.Input<String> metricId,

  /// Used for safe search. In the case, the metric will be a safety metric. You must provide a separate metric for objective metric.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1StudySpecMetricSpecSafetyMetricConfig?
  >?
  safetyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goal':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpecMetricSpecGoal,
            String
          >(goal, (value) => value.wireValue),
      'metricId': metricId,
      'safetyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1StudySpecMetricSpecSafetyMetricConfig,
            Map<String, dynamic>
          >(safetyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goal: pulumi.decodeEnumInput(
        map['goal'],
        GoogleCloudAiplatformV1beta1StudySpecMetricSpecGoal.fromValue,
      ),
      metricId: pulumi.decodeInput(map['metricId'], pulumi.decodeString),
      safetyConfig: pulumi.decodeOptionalObjectInput(
        map['safetyConfig'],
        GoogleCloudAiplatformV1beta1StudySpecMetricSpecSafetyMetricConfig
            .fromMap,
      ),
    );
  }
}
