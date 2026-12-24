// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals.dart';

class const GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThreshold({
  required final pulumi.Input<
    GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals
  >
  confidenceIntervals,

  /// Suggested threshold.
  required final pulumi.Input<double> mean,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceIntervals':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals,
            Map<String, dynamic>
          >(confidenceIntervals, (value) => value.toMap()),
      'mean': mean,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceIntervals: pulumi.decodeObjectInput(
        map['confidenceIntervals'],
        GetApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals
            .fromMap,
      ),
      mean: pulumi.decodeInput(map['mean'], pulumi.decodeNumber),
    );
  }
}
