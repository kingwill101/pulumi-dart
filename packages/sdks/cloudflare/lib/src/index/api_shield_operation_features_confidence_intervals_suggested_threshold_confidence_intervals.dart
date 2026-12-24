// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals_p90.dart';
import 'api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals_p95.dart';
import 'api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals_p99.dart';

class const ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals({
  /// Upper and lower bound for percentile estimate
  final pulumi.Input<
    ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90?
  >?
  p90,

  /// Upper and lower bound for percentile estimate
  final pulumi.Input<
    ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95?
  >?
  p95,

  /// Upper and lower bound for percentile estimate
  final pulumi.Input<
    ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99?
  >?
  p99,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'p90':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90,
            Map<String, dynamic>
          >(p90, (value) => value.toMap()),
      'p95':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95,
            Map<String, dynamic>
          >(p95, (value) => value.toMap()),
      'p99':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99,
            Map<String, dynamic>
          >(p99, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      p90: pulumi.decodeOptionalObjectInput(
        map['p90'],
        ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90
            .fromMap,
      ),
      p95: pulumi.decodeOptionalObjectInput(
        map['p95'],
        ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95
            .fromMap,
      ),
      p99: pulumi.decodeOptionalObjectInput(
        map['p99'],
        ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99
            .fromMap,
      ),
    );
  }
}
