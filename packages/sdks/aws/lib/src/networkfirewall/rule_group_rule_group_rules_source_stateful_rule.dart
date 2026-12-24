// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rules_source_stateful_rule_header.dart';
import 'rule_group_rule_group_rules_source_stateful_rule_rule_option.dart';

class const RuleGroupRuleGroupRulesSourceStatefulRule({
  /// Action to take with packets in a traffic flow when the flow matches the stateful rule criteria. For all actions, AWS Network Firewall performs the specified action and discontinues stateful inspection of the traffic flow. Valid values: `ALERT`, `DROP`, `PASS`, or `REJECT`.
  required final pulumi.Input<String> action,

  /// Configuration block containing the stateful 5-tuple inspection criteria for the rule, used to inspect traffic flows. See `header` below for details.
  required final pulumi.Input<RuleGroupRuleGroupRulesSourceStatefulRuleHeader>
  header,

  /// Set of configuration blocks containing additional settings for a stateful rule. See `ruleOption` below for details.
  required final pulumi.Input<
    List<RuleGroupRuleGroupRulesSourceStatefulRuleRuleOption>
  >
  ruleOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'header':
          pulumi.Input.mapInputValue<
            RuleGroupRuleGroupRulesSourceStatefulRuleHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'ruleOptions':
          pulumi.Input.mapInputValue<
            List<RuleGroupRuleGroupRulesSourceStatefulRuleRuleOption>,
            List<Map<String, dynamic>>
          >(
            ruleOptions,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRulesSourceStatefulRuleRuleOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      header: pulumi.decodeObjectInput(
        map['header'],
        RuleGroupRuleGroupRulesSourceStatefulRuleHeader.fromMap,
      ),
      ruleOptions: pulumi.decodeInput(
        map['ruleOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRulesSourceStatefulRuleRuleOption.fromMap,
        ),
      ),
    );
  }
}
