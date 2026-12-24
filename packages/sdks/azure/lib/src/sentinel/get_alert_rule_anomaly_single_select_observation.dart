// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleAnomalySingleSelectObservation({
  /// The description of the threshold observation.
  required final pulumi.Input<String> description,

  /// The guid of this Sentinel Alert Rule Template. Either `displayName` or `name` have to be specified.
  required final pulumi.Input<String> name,

  /// A list of supported values of the single select observation.
  required final pulumi.Input<List<String>> supportedValues,

  /// The value of the threshold observation.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'supportedValues': supportedValues,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      supportedValues: pulumi.decodeInput(
        map['supportedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
