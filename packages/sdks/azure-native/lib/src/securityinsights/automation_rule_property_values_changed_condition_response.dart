// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRulePropertyValuesChangedConditionResponse({
  final pulumi.Input<String?>? changeType,
  final pulumi.Input<String?>? operator,
  final pulumi.Input<String?>? propertyName,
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
        pulumi.decodeString,
      ),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
      propertyValues: pulumi.decodeOptionalInput(
        map['propertyValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
