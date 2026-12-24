// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleAnomalyThresholdObservation({
  /// The description of the threshold observation.
  required final pulumi.Input<String> description,

  /// The max value of the threshold observation.
  required final pulumi.Input<String> max,

  /// The min value of the threshold observation.
  required final pulumi.Input<String> min,

  /// The guid of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
  required final pulumi.Input<String> name,

  /// The value of the threshold observation.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'max': max,
      'min': min,
      'name': name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      max: pulumi.decodeInput(map['max'], pulumi.decodeString),
      min: pulumi.decodeInput(map['min'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
