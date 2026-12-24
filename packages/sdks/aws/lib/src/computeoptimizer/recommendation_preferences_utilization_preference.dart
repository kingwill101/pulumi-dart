// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommendation_preferences_utilization_preference_metric_parameters.dart';

class const RecommendationPreferencesUtilizationPreference({
  /// The name of the resource utilization metric name to customize. Valid values: `CpuUtilization`, `MemoryUtilization`.
  required final pulumi.Input<String> metricName,

  /// The parameters to set when customizing the resource utilization thresholds.
  required final pulumi.Input<
    RecommendationPreferencesUtilizationPreferenceMetricParameters
  >
  metricParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': metricName,
      'metricParameters':
          pulumi.Input.mapInputValue<
            RecommendationPreferencesUtilizationPreferenceMetricParameters,
            Map<String, dynamic>
          >(metricParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricParameters: pulumi.decodeObjectInput(
        map['metricParameters'],
        RecommendationPreferencesUtilizationPreferenceMetricParameters.fromMap,
      ),
    );
  }
}
