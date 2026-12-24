// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_condition_response.dart';

/// The `AdvanceRollout` automation rule will automatically advance a successful Rollout to the next phase.
class const AdvanceRolloutRuleResponse({
  /// Information around the state of the Automation rule.
  required final pulumi.Input<AutomationRuleConditionResponse> condition,

  /// Optional. Proceeds only after phase name matched any one in the list. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$`.
  required final pulumi.Input<List<String>> sourcePhases,

  /// Optional. How long to wait after a rollout is finished.
  required final pulumi.Input<String> wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            AutomationRuleConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'sourcePhases': sourcePhases,
      'wait': wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        AutomationRuleConditionResponse.fromMap,
      ),
      sourcePhases: pulumi.decodeInput(
        map['sourcePhases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      wait: pulumi.decodeInput(map['wait'], pulumi.decodeString),
    );
  }
}
