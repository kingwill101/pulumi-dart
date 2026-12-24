// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_rule_action.dart';
import 'prevention_content_policy_rule_condition.dart';

class const PreventionContentPolicyRule({
  /// The action to take if the rule matches.
  /// Structure is documented below.
  required final pulumi.Input<PreventionContentPolicyRuleAction> action,

  /// List of conditions that must be met for this rule to apply.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionContentPolicyRuleCondition>?>? conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionContentPolicyRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        PreventionContentPolicyRuleAction.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyRuleCondition.fromMap,
        ),
      ),
    );
  }
}
