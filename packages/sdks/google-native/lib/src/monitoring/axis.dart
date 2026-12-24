// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'axis_scale.dart';

/// A chart axis.
class const Axis({
  /// The label of the axis.
  final pulumi.Input<String?>? label,

  /// The axis scale. By default, a linear scale is used.
  final pulumi.Input<AxisScale?>? scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': ?label,
      'scale': ?pulumi.Input.mapOptionalInputValue<AxisScale, String>(
        scale,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      scale: pulumi.decodeEnumOptionalInput(map['scale'], AxisScale.fromValue),
    );
  }
}
