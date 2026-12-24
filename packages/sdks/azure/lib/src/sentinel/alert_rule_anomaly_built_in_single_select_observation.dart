// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleAnomalyBuiltInSingleSelectObservation({
  /// The description of the threshold observation.
  final pulumi.Input<String?>? description,

  /// The Name of the built-in Anomaly Alert Rule.
  final pulumi.Input<String?>? name,

  /// A list of supported values of the single select observation.
  final pulumi.Input<List<String>?>? supportedValues,

  /// The value of the threshold observation.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'supportedValues': ?supportedValues,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      supportedValues: pulumi.decodeOptionalInput(
        map['supportedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
