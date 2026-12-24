// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRulePropertyValuesCondition({
  final pulumi.Input<dynamic>? operator,

  /// The property to evaluate in an automation rule property condition.
  final pulumi.Input<dynamic>? propertyName,
  final pulumi.Input<List<String>?>? propertyValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operator': ?operator,
      'propertyName': ?propertyName,
      'propertyValues': ?propertyValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeOptionalInput(map['operator'], (value) => value),
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        (value) => value,
      ),
      propertyValues: pulumi.decodeOptionalInput(
        map['propertyValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
