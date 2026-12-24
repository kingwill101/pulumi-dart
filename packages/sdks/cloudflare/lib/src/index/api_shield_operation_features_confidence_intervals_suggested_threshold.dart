// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features_confidence_intervals_suggested_threshold_confidence_intervals.dart';

class const ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThreshold({
  final pulumi.Input<
    ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals?
  >?
  confidenceIntervals,

  /// Suggested threshold.
  final pulumi.Input<double?>? mean,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceIntervals':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals,
            Map<String, dynamic>
          >(confidenceIntervals, (value) => value.toMap()),
      'mean': ?mean,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceIntervals: pulumi.decodeOptionalObjectInput(
        map['confidenceIntervals'],
        ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThresholdConfidenceIntervals
            .fromMap,
      ),
      mean: pulumi.decodeOptionalInput(map['mean'], pulumi.decodeNumber),
    );
  }
}
