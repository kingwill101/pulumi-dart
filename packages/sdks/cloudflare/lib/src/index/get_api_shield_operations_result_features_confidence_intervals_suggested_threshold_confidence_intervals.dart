// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result_features_confidence_intervals_suggested_threshold_confidence_intervals_p90.dart';
import 'get_api_shield_operations_result_features_confidence_intervals_suggested_threshold_confidence_intervals_p95.dart';
import 'get_api_shield_operations_result_features_confidence_intervals_suggested_threshold_confidence_intervals_p99.dart';

class const GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals({
  /// Upper and lower bound for percentile estimate
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90
  >
  p90,

  /// Upper and lower bound for percentile estimate
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95
  >
  p95,

  /// Upper and lower bound for percentile estimate
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99
  >
  p99,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'p90':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90,
            Map<String, dynamic>
          >(p90, (value) => value.toMap()),
      'p95':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95,
            Map<String, dynamic>
          >(p95, (value) => value.toMap()),
      'p99':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99,
            Map<String, dynamic>
          >(p99, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      p90: pulumi.decodeObjectInput(
        map['p90'],
        GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP90
            .fromMap,
      ),
      p95: pulumi.decodeObjectInput(
        map['p95'],
        GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP95
            .fromMap,
      ),
      p99: pulumi.decodeObjectInput(
        map['p99'],
        GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervalsP99
            .fromMap,
      ),
    );
  }
}
