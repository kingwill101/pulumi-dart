// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_boolean_condition_response.dart';

/// Describes an automation rule condition that applies a boolean operator (e.g AND, OR) to conditions
class const BooleanConditionPropertiesResponse({
  /// Describes an automation rule condition with boolean operators.
  final pulumi.Input<AutomationRuleBooleanConditionResponse?>?
  conditionProperties,

  /// Expected value is 'Boolean'.
  required final pulumi.Input<String> conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleBooleanConditionResponse,
            Map<String, dynamic>
          >(conditionProperties, (value) => value.toMap()),
      'conditionType': conditionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionProperties: pulumi.decodeOptionalObjectInput(
        map['conditionProperties'],
        AutomationRuleBooleanConditionResponse.fromMap,
      ),
      conditionType: pulumi.decodeInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
