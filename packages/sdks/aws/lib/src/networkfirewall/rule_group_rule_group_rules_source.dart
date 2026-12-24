// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rules_source_rules_source_list.dart';
import 'rule_group_rule_group_rules_source_stateful_rule.dart';
import 'rule_group_rule_group_rules_source_stateless_rules_and_custom_actions.dart';

class const RuleGroupRuleGroupRulesSource({
  /// Configuration block containing **stateful** inspection criteria for a domain list rule group. See `rulesSourceList` below for details.
  final pulumi.Input<RuleGroupRuleGroupRulesSourceRulesSourceList?>?
  rulesSourceList,

  /// Stateful inspection criteria, provided in Suricata compatible rules. These rules contain the inspection criteria and the action to take for traffic that matches the criteria, so this type of rule group doesn’t have a separate action setting.
  final pulumi.Input<String?>? rulesString,

  /// Set of configuration blocks containing **stateful** inspection criteria for 5-tuple rules to be used together in a rule group. See `statefulRule` below for details.
  final pulumi.Input<List<RuleGroupRuleGroupRulesSourceStatefulRule>?>?
  statefulRules,

  /// Configuration block containing **stateless** inspection criteria for a stateless rule group. See `statelessRulesAndCustomActions` below for details.
  final pulumi.Input<
    RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActions?
  >?
  statelessRulesAndCustomActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rulesSourceList':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleGroupRulesSourceRulesSourceList,
            Map<String, dynamic>
          >(rulesSourceList, (value) => value.toMap()),
      'rulesString': ?rulesString,
      'statefulRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRuleGroupRulesSourceStatefulRule>,
            List<Map<String, dynamic>>
          >(
            statefulRules,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRulesSourceStatefulRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessRulesAndCustomActions':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActions,
            Map<String, dynamic>
          >(statelessRulesAndCustomActions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rulesSourceList: pulumi.decodeOptionalObjectInput(
        map['rulesSourceList'],
        RuleGroupRuleGroupRulesSourceRulesSourceList.fromMap,
      ),
      rulesString: pulumi.decodeOptionalInput(
        map['rulesString'],
        pulumi.decodeString,
      ),
      statefulRules: pulumi.decodeOptionalInput(
        map['statefulRules'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRulesSourceStatefulRule.fromMap,
        ),
      ),
      statelessRulesAndCustomActions: pulumi.decodeOptionalObjectInput(
        map['statelessRulesAndCustomActions'],
        RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActions.fromMap,
      ),
    );
  }
}
