// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rule_group_reference_statement_excluded_rule.dart';
import 'web_acl_rule_statement_rule_group_reference_statement_rule_action_override.dart';

class const WebAclRuleStatementRuleGroupReferenceStatement({
  /// ARN of the rule group to reference.
  required final pulumi.Input<String> arn,

  /// Rules to exclude from the rule group. See Excluded Rule below.
  final pulumi.Input<
    List<WebAclRuleStatementRuleGroupReferenceStatementExcludedRule>?
  >?
  excludedRules,

  /// Override actions for specific rules within the rule group. See Rule Action Override below.
  final pulumi.Input<
    List<WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverride>?
  >?
  ruleActionOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'excludedRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleStatementRuleGroupReferenceStatementExcludedRule>,
            List<Map<String, dynamic>>
          >(
            excludedRules,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRuleGroupReferenceStatementExcludedRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleActionOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverride
            >,
            List<Map<String, dynamic>>
          >(
            ruleActionOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      excludedRules: pulumi.decodeOptionalInput(
        map['excludedRules'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRuleGroupReferenceStatementExcludedRule.fromMap,
        ),
      ),
      ruleActionOverrides: pulumi.decodeOptionalInput(
        map['ruleActionOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverride
              .fromMap,
        ),
      ),
    );
  }
}
