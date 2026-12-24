// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MetricValueStatus holds the current value for a metric
class const MetricValueStatusPatchAutoscalingV2beta2({
  /// currentAverageUtilization is the current value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods.
  final pulumi.Input<int?>? averageUtilization,

  /// averageValue is the current value of the average of the metric across all relevant pods (as a quantity)
  final pulumi.Input<String?>? averageValue,

  /// value is the current value of the metric (as a quantity).
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageUtilization': ?averageUtilization,
      'averageValue': ?averageValue,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      averageUtilization: pulumi.decodeOptionalInput(
        map['averageUtilization'],
        pulumi.decodeInt,
      ),
      averageValue: pulumi.decodeOptionalInput(
        map['averageValue'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
