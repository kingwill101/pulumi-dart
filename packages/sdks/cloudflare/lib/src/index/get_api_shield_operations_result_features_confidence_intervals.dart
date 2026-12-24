// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result_features_confidence_intervals_suggested_threshold.dart';

class const GetApiShieldOperationsResultFeaturesConfidenceIntervals({
  required final pulumi.Input<String> lastUpdated,
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThreshold
  >
  suggestedThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdated': lastUpdated,
      'suggestedThreshold':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThreshold,
            Map<String, dynamic>
          >(suggestedThreshold, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      suggestedThreshold: pulumi.decodeObjectInput(
        map['suggestedThreshold'],
        GetApiShieldOperationsResultFeaturesConfidenceIntervalsSuggestedThreshold
            .fromMap,
      ),
    );
  }
}
