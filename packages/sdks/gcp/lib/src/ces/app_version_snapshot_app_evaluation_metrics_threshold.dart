// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_app_evaluation_metrics_threshold_golden_evaluation_metrics_threshold.dart';

class const AppVersionSnapshotAppEvaluationMetricsThreshold({
  /// (Output)
  /// Settings for golden evaluations.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThreshold
    >?
  >?
  goldenEvaluationMetricsThresholds,

  /// (Output)
  /// The hallucination metric behavior for golden evaluations.
  /// Possible values:
  /// DISABLED
  /// ENABLED
  final pulumi.Input<String?>? goldenHallucinationMetricBehavior,

  /// (Output)
  /// The hallucination metric behavior for scenario evaluations.
  /// Possible values:
  /// DISABLED
  /// ENABLED
  final pulumi.Input<String?>? scenarioHallucinationMetricBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldenEvaluationMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThreshold
            >,
            List<Map<String, dynamic>>
          >(
            goldenEvaluationMetricsThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'goldenHallucinationMetricBehavior': ?goldenHallucinationMetricBehavior,
      'scenarioHallucinationMetricBehavior':
          ?scenarioHallucinationMetricBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goldenEvaluationMetricsThresholds: pulumi.decodeOptionalInput(
        map['goldenEvaluationMetricsThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThreshold
              .fromMap,
        ),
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
