// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleAnomalyBuiltInThresholdObservation({
  /// The description of the threshold observation.
  final pulumi.Input<String?>? description,

  /// The max value of the threshold observation.
  final pulumi.Input<String?>? max,

  /// The min value of the threshold observation.
  final pulumi.Input<String?>? min,

  /// The Name of the built-in Anomaly Alert Rule.
  final pulumi.Input<String?>? name,

  /// The value of the threshold observation.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'max': ?max,
      'min': ?min,
      'name': ?name,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeString),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
