// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionHyperParameterRangesContinuousParameterRange({
  /// Maximum value.
  required final pulumi.Input<String> maxValue,

  /// Minimum value.
  required final pulumi.Input<String> minValue,

  /// Parameter name.
  required final pulumi.Input<String> name,

  /// Scaling rule for the range.
  final pulumi.Input<String?>? scalingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxValue': maxValue,
      'minValue': minValue,
      'name': name,
      'scalingType': ?scalingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeInput(map['maxValue'], pulumi.decodeString),
      minValue: pulumi.decodeInput(map['minValue'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scalingType: pulumi.decodeOptionalInput(
        map['scalingType'],
        pulumi.decodeString,
      ),
    );
  }
}
