// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features_confidence_intervals_suggested_threshold.dart';

class const ApiShieldOperationFeaturesConfidenceIntervals({
  final pulumi.Input<String?>? lastUpdated,
  final pulumi.Input<
    ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThreshold?
  >?
  suggestedThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdated': ?lastUpdated,
      'suggestedThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThreshold,
            Map<String, dynamic>
          >(suggestedThreshold, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      suggestedThreshold: pulumi.decodeOptionalObjectInput(
        map['suggestedThreshold'],
        ApiShieldOperationFeaturesConfidenceIntervalsSuggestedThreshold.fromMap,
      ),
    );
  }
}
