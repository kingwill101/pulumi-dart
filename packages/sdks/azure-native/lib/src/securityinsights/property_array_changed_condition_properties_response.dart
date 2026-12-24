// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_property_array_changed_values_condition_response.dart';

/// Describes an automation rule condition that evaluates an array property's value change
class const PropertyArrayChangedConditionPropertiesResponse({
  final pulumi.Input<
    AutomationRulePropertyArrayChangedValuesConditionResponse?
  >?
  conditionProperties,

  /// Expected value is 'PropertyArrayChanged'.
  required final pulumi.Input<String> conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRulePropertyArrayChangedValuesConditionResponse,
            Map<String, dynamic>
          >(conditionProperties, (value) => value.toMap()),
      'conditionType': conditionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionProperties: pulumi.decodeOptionalObjectInput(
        map['conditionProperties'],
        AutomationRulePropertyArrayChangedValuesConditionResponse.fromMap,
      ),
      conditionType: pulumi.decodeInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
