// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MetricTarget defines the target value, average value, or average utilization of a specific metric
class const MetricTargetPatchAutoscalingV2beta2({
  /// averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type
  final pulumi.Input<int?>? averageUtilization,

  /// averageValue is the target value of the average of the metric across all relevant pods (as a quantity)
  final pulumi.Input<String?>? averageValue,

  /// type represents whether the metric type is Utilization, Value, or AverageValue
  final pulumi.Input<String?>? type,

  /// value is the target value of the metric (as a quantity).
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageUtilization': ?averageUtilization,
      'averageValue': ?averageValue,
      'type': ?type,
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
