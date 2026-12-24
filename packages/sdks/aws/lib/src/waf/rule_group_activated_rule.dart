// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_activated_rule_action.dart';

class const RuleGroupActivatedRule({
  /// Action that CloudFront or AWS WAF takes when a web request matches the conditions in the rule. See `action` Block below for details.
  required final pulumi.Input<RuleGroupActivatedRuleAction> action,

  /// Order in which the rules are evaluated. Rules with a lower value are evaluated before rules with a higher value.
  required final pulumi.Input<int> priority,

  /// ID of a rule.
  required final pulumi.Input<String> ruleId,

  /// Rule type, either `REGULAR`, `RATE_BASED`, or `GROUP`. Defaults to `REGULAR`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            RuleGroupActivatedRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'priority': priority,
      'ruleId': ruleId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RuleGroupActivatedRuleAction.fromMap,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
