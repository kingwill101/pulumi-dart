// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_property_array_changed_values_condition.dart';

/// Describes an automation rule condition that evaluates an array property's value change
class const PropertyArrayChangedConditionProperties({
  final pulumi.Input<AutomationRulePropertyArrayChangedValuesCondition?>?
  conditionProperties,

  /// Expected value is 'PropertyArrayChanged'.
  required final pulumi.Input<String> conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRulePropertyArrayChangedValuesCondition,
            Map<String, dynamic>
          >(conditionProperties, (value) => value.toMap()),
      'conditionType': conditionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionProperties: pulumi.decodeOptionalObjectInput(
        map['conditionProperties'],
        AutomationRulePropertyArrayChangedValuesCondition.fromMap,
      ),
      conditionType: pulumi.decodeInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
