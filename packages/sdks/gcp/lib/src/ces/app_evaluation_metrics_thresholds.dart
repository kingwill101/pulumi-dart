// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_evaluation_metrics_thresholds_golden_evaluation_metrics_thresholds.dart';

class const AppEvaluationMetricsThresholds({
  /// Settings for golden evaluations.
  /// Structure is documented below.
  final pulumi.Input<
    AppEvaluationMetricsThresholdsGoldenEvaluationMetricsThresholds?
  >?
  goldenEvaluationMetricsThresholds,

  /// The hallucination metric behavior for golden evaluations.
  /// Possible values are: `DISABLED`, `ENABLED`.
  final pulumi.Input<String?>? goldenHallucinationMetricBehavior,

  /// The hallucination metric behavior for scenario evaluations.
  /// Possible values are: `DISABLED`, `ENABLED`.
  final pulumi.Input<String?>? scenarioHallucinationMetricBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldenEvaluationMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            AppEvaluationMetricsThresholdsGoldenEvaluationMetricsThresholds,
            Map<String, dynamic>
          >(goldenEvaluationMetricsThresholds, (value) => value.toMap()),
      'goldenHallucinationMetricBehavior': ?goldenHallucinationMetricBehavior,
      'scenarioHallucinationMetricBehavior':
          ?scenarioHallucinationMetricBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goldenEvaluationMetricsThresholds: pulumi.decodeOptionalObjectInput(
        map['goldenEvaluationMetricsThresholds'],
        AppEvaluationMetricsThresholdsGoldenEvaluationMetricsThresholds.fromMap,
      ),
      goldenHallucinationMetricBehavior: pulumi.decodeOptionalInput(
        map['goldenHallucinationMetricBehavior'],
        pulumi.decodeString,
      ),
      scenarioHallucinationMetricBehavior: pulumi.decodeOptionalInput(
        map['scenarioHallucinationMetricBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
