// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_property_array_values_condition.dart';

/// Describes an automation rule condition that evaluates an array property's value
class const PropertyArrayConditionProperties({
  /// Describes an automation rule condition on array properties.
  final pulumi.Input<AutomationRulePropertyArrayValuesCondition?>?
  conditionProperties,

  /// Expected value is 'PropertyArray'.
  required final pulumi.Input<String> conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRulePropertyArrayValuesCondition,
            Map<String, dynamic>
          >(conditionProperties, (value) => value.toMap()),
      'conditionType': conditionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionProperties: pulumi.decodeOptionalObjectInput(
        map['conditionProperties'],
        AutomationRulePropertyArrayValuesCondition.fromMap,
      ),
      conditionType: pulumi.decodeInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
