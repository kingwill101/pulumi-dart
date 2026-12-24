// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threshold_color.dart';
import 'threshold_direction.dart';
import 'threshold_target_axis.dart';

/// Defines a threshold for categorizing time series values.
class const Threshold({
  /// The state color for this threshold. Color is not allowed in a XyChart.
  final pulumi.Input<ThresholdColor?>? color,

  /// The direction for the current threshold. Direction is not allowed in a XyChart.
  final pulumi.Input<ThresholdDirection?>? direction,

  /// A label for the threshold.
  final pulumi.Input<String?>? label,

  /// The target axis to use for plotting the threshold. Target axis is not allowed in a Scorecard.
  final pulumi.Input<ThresholdTargetAxis?>? targetAxis,

  /// The value of the threshold. The value should be defined in the native scale of the metric.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': ?pulumi.Input.mapOptionalInputValue<ThresholdColor, String>(
        color,
        (value) => value.wireValue,
      ),
      'direction':
          ?pulumi.Input.mapOptionalInputValue<ThresholdDirection, String>(
            direction,
            (value) => value.wireValue,
          ),
      'label': ?label,
      'targetAxis':
          ?pulumi.Input.mapOptionalInputValue<ThresholdTargetAxis, String>(
            targetAxis,
            (value) => value.wireValue,
          ),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeEnumOptionalInput(
        map['color'],
        ThresholdColor.fromValue,
      ),
      direction: pulumi.decodeEnumOptionalInput(
        map['direction'],
        ThresholdDirection.fromValue,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      targetAxis: pulumi.decodeEnumOptionalInput(
        map['targetAxis'],
        ThresholdTargetAxis.fromValue,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
