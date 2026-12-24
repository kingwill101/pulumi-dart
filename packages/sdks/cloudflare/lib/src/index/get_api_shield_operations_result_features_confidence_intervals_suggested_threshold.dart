// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result_features_confidence_intervals_suggested_threshold_confidence_intervals.dart';

class const GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThreshold({
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals
  >
  confidenceIntervals,

  /// Suggested threshold.
  required final pulumi.Input<double> mean,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceIntervals':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals,
            Map<String, dynamic>
          >(confidenceIntervals, (value) => value.toMap()),
      'mean': mean,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceIntervals: pulumi.decodeObjectInput(
        map['confidenceIntervals'],
        GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals
            .fromMap,
      ),
      mean: pulumi.decodeInput(map['mean'], pulumi.decodeNumber),
    );
  }
}
