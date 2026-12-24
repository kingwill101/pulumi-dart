// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_boost_action_interpolation_boost_spec_control_point.dart';

class const ControlBoostActionInterpolationBoostSpec({
  /// The attribute type to be used to determine the boost amount.
  /// Possible values are: `NUMERICAL`, `FRESHNESS`.
  final pulumi.Input<String?>? attributeType,

  /// The control points used to define the curve.
  /// Structure is documented below.
  final pulumi.Input<ControlBoostActionInterpolationBoostSpecControlPoint?>?
  controlPoint,

  /// The name of the field whose value will be used to determine the boost amount.
  final pulumi.Input<String?>? fieldName,

  /// The interpolation type to be applied to connect the control points.
  /// Possible values are: `LINEAR`.
  final pulumi.Input<String?>? interpolationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeType': ?attributeType,
      'controlPoint':
          ?pulumi.Input.mapOptionalInputValue<
            ControlBoostActionInterpolationBoostSpecControlPoint,
            Map<String, dynamic>
          >(controlPoint, (value) => value.toMap()),
      'fieldName': ?fieldName,
      'interpolationType': ?interpolationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeType: pulumi.decodeOptionalInput(
        map['attributeType'],
        pulumi.decodeString,
      ),
      controlPoint: pulumi.decodeOptionalObjectInput(
        map['controlPoint'],
        ControlBoostActionInterpolationBoostSpecControlPoint.fromMap,
      ),
      fieldName: pulumi.decodeOptionalInput(
        map['fieldName'],
        pulumi.decodeString,
      ),
      interpolationType: pulumi.decodeOptionalInput(
        map['interpolationType'],
        pulumi.decodeString,
      ),
    );
  }
}
