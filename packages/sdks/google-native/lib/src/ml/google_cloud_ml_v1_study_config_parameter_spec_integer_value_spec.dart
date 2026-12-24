// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudMlV1StudyConfigParameterSpecIntegerValueSpec({
  /// Must be specified if type is `INTEGER`. Maximum value of the parameter.
  final pulumi.Input<String?>? maxValue,

  /// Must be specified if type is `INTEGER`. Minimum value of the parameter.
  final pulumi.Input<String?>? minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxValue': ?maxValue, 'minValue': ?minValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeString,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeString,
      ),
    );
  }
}
