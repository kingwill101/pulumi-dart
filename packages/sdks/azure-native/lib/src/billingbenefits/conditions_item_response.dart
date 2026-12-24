// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Condition for a discount.
class const ConditionsItemResponse({
  final pulumi.Input<String?>? conditionName,
  final pulumi.Input<String?>? type,

  /// These items are open-ended strings.
  final pulumi.Input<List<String>?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionName': ?conditionName,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionName: pulumi.decodeOptionalInput(
        map['conditionName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
