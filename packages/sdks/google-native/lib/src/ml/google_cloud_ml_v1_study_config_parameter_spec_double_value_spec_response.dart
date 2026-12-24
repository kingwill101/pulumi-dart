// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudMlV1StudyConfigParameterSpecDoubleValueSpecResponse({
  /// Must be specified if type is `DOUBLE`. Maximum value of the parameter.
  required final pulumi.Input<double> maxValue,

  /// Must be specified if type is `DOUBLE`. Minimum value of the parameter.
  required final pulumi.Input<double> minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxValue': maxValue, 'minValue': minValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeInput(map['maxValue'], pulumi.decodeNumber),
      minValue: pulumi.decodeInput(map['minValue'], pulumi.decodeNumber),
    );
  }
}
