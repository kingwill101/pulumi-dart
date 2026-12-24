// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals_p90.dart';
import 'get_api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals_p95.dart';
import 'get_api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals_p99.dart';

class const GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals({
  /// Upper and lower bound for percentile estimate
  required final pulumi.Input<
    GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90
  >
  p90,

  /// Upper and lower bound for percentile estimate
  required final pulumi.Input<
    GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95
  >
  p95,

  /// Upper and lower bound for percentile estimate
  required final pulumi.Input<
    GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99
  >
  p99,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'p90':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90,
            Map<String, dynamic>
          >(p90, (value) => value.toMap()),
      'p95':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95,
            Map<String, dynamic>
          >(p95, (value) => value.toMap()),
      'p99':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99,
            Map<String, dynamic>
          >(p99, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      p90: pulumi.decodeObjectInput(
        map['p90'],
        GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90
            .fromMap,
      ),
      p95: pulumi.decodeObjectInput(
        map['p95'],
        GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95
            .fromMap,
      ),
      p99: pulumi.decodeObjectInput(
        map['p99'],
        GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99
            .fromMap,
      ),
    );
  }
}
