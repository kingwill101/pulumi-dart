// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpec({
  /// Must be specified if type is `DOUBLE`. Maximum value of the parameter.
  final pulumi.Input<double?>? maxValue,

  /// Must be specified if type is `DOUBLE`. Minimum value of the parameter.
  final pulumi.Input<double?>? minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxValue': ?maxValue, 'minValue': ?minValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeNumber,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}
