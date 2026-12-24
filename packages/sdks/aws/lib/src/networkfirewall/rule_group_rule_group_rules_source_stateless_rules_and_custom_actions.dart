// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rules_source_stateless_rules_and_custom_actions_custom_action.dart';
import 'rule_group_rule_group_rules_source_stateless_rules_and_custom_actions_stateless_rule.dart';

class const RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActions({
  /// Set of configuration blocks containing custom action definitions that are available for use by the set of `stateless rule`. See `customAction` below for details.
  final pulumi.Input<
    List<
      RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomAction
    >?
  >?
  customActions,

  /// Set of configuration blocks containing the stateless rules for use in the stateless rule group. See `statelessRule` below for details.
  required final pulumi.Input<
    List<
      RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRule
    >
  >
  statelessRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomAction
            >,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessRules':
          pulumi.Input.mapInputValue<
            List<
              RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRule
            >,
            List<Map<String, dynamic>>
          >(
            statelessRules,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActions: pulumi.decodeOptionalInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomAction
              .fromMap,
        ),
      ),
      statelessRules: pulumi.decodeInput(
        map['statelessRules'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRule
              .fromMap,
        ),
      ),
    );
  }
}
