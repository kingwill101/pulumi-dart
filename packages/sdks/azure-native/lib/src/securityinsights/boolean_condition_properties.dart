// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_boolean_condition.dart';

/// Describes an automation rule condition that applies a boolean operator (e.g AND, OR) to conditions
class const BooleanConditionProperties({
  /// Describes an automation rule condition with boolean operators.
  final pulumi.Input<AutomationRuleBooleanCondition?>? conditionProperties,

  /// Expected value is 'Boolean'.
  required final pulumi.Input<String> conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleBooleanCondition,
            Map<String, dynamic>
          >(conditionProperties, (value) => value.toMap()),
      'conditionType': conditionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionProperties: pulumi.decodeOptionalObjectInput(
        map['conditionProperties'],
        AutomationRuleBooleanCondition.fromMap,
      ),
      conditionType: pulumi.decodeInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
