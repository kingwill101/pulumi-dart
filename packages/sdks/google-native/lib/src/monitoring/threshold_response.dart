// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a threshold for categorizing time series values.
class const ThresholdResponse({
  /// The state color for this threshold. Color is not allowed in a XyChart.
  required final pulumi.Input<String> color,

  /// The direction for the current threshold. Direction is not allowed in a XyChart.
  required final pulumi.Input<String> direction,

  /// A label for the threshold.
  required final pulumi.Input<String> label,

  /// The target axis to use for plotting the threshold. Target axis is not allowed in a Scorecard.
  required final pulumi.Input<String> targetAxis,

  /// The value of the threshold. The value should be defined in the native scale of the metric.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': color,
      'direction': direction,
      'label': label,
      'targetAxis': targetAxis,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeInput(map['color'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      targetAxis: pulumi.decodeInput(map['targetAxis'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
