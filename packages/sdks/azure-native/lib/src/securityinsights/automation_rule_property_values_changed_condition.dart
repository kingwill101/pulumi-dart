// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRulePropertyValuesChangedCondition({
  final pulumi.Input<dynamic>? changeType,
  final pulumi.Input<dynamic>? operator,
  final pulumi.Input<dynamic>? propertyName,
  final pulumi.Input<List<String>?>? propertyValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeType': ?changeType,
      'operator': ?operator,
      'propertyName': ?propertyName,
      'propertyValues': ?propertyValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeType: pulumi.decodeOptionalInput(
        map['changeType'],
        (value) => value,
      ),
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
