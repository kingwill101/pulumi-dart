// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_app_evaluation_metrics_threshold_golden_evaluation_metrics_threshold_expectation_level_metrics_threshold.dart';
import 'app_version_snapshot_app_evaluation_metrics_threshold_golden_evaluation_metrics_threshold_tool_matching_setting.dart';
import 'app_version_snapshot_app_evaluation_metrics_threshold_golden_evaluation_metrics_threshold_turn_level_metrics_threshold.dart';

class const AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThreshold({
  /// (Output)
  /// Expectation level metrics thresholds.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdExpectationLevelMetricsThreshold
    >?
  >?
  expectationLevelMetricsThresholds,

  /// (Output)
  /// The tool matching settings. An extra tool call is a tool call that is
  /// present in the execution but does not match any tool call in the golden
  /// expectation.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdToolMatchingSetting
    >?
  >?
  toolMatchingSettings,

  /// (Output)
  /// Turn level metrics thresholds.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdTurnLevelMetricsThreshold
    >?
  >?
  turnLevelMetricsThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expectationLevelMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdExpectationLevelMetricsThreshold
            >,
            List<Map<String, dynamic>>
          >(
            expectationLevelMetricsThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdExpectationLevelMetricsThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolMatchingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdToolMatchingSetting
            >,
            List<Map<String, dynamic>>
          >(
            toolMatchingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdToolMatchingSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'turnLevelMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdTurnLevelMetricsThreshold
            >,
            List<Map<String, dynamic>>
          >(
            turnLevelMetricsThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdTurnLevelMetricsThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expectationLevelMetricsThresholds: pulumi.decodeOptionalInput(
        map['expectationLevelMetricsThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdExpectationLevelMetricsThreshold
              .fromMap,
        ),
      ),
      toolMatchingSettings: pulumi.decodeOptionalInput(
        map['toolMatchingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdToolMatchingSetting
              .fromMap,
        ),
      ),
      turnLevelMetricsThresholds: pulumi.decodeOptionalInput(
        map['turnLevelMetricsThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdTurnLevelMetricsThreshold
              .fromMap,
        ),
      ),
    );
  }
}
