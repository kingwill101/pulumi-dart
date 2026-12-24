// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_property_values_changed_condition.dart';

/// Describes an automation rule condition that evaluates a property's value change
class const PropertyChangedConditionProperties({
  final pulumi.Input<AutomationRulePropertyValuesChangedCondition?>?
  conditionProperties,

  /// Expected value is 'PropertyChanged'.
  required final pulumi.Input<String> conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRulePropertyValuesChangedCondition,
            Map<String, dynamic>
          >(conditionProperties, (value) => value.toMap()),
      'conditionType': conditionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionProperties: pulumi.decodeOptionalObjectInput(
        map['conditionProperties'],
        AutomationRulePropertyValuesChangedCondition.fromMap,
      ),
      conditionType: pulumi.decodeInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
