// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlBoostActionInterpolationBoostSpecControlPoint({
  /// The attribute value of the control point.
  final pulumi.Input<String?>? attributeValue,

  /// The value between -1 to 1 by which to boost the score if the attributeValue
  /// evaluates to the value specified above.
  final pulumi.Input<double?>? boostAmount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeValue': ?attributeValue,
      'boostAmount': ?boostAmount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeValue: pulumi.decodeOptionalInput(
        map['attributeValue'],
        pulumi.decodeString,
      ),
      boostAmount: pulumi.decodeOptionalInput(
        map['boostAmount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
