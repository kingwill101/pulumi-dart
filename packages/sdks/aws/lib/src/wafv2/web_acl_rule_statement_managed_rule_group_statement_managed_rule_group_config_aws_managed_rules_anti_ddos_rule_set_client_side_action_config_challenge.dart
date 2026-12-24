// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_anti_ddos_rule_set_client_side_action_config_challenge_exempt_uri_regular_expression.dart';

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallenge({
  final pulumi.Input<
    List<
      WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression
    >?
  >?
  exemptUriRegularExpressions,
  final pulumi.Input<String?>? sensitivity,
  required final pulumi.Input<String> usageOfAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exemptUriRegularExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression
            >,
            List<Map<String, dynamic>>
          >(
            exemptUriRegularExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitivity': ?sensitivity,
      'usageOfAction': usageOfAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exemptUriRegularExpressions: pulumi.decodeOptionalInput(
        map['exemptUriRegularExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression
              .fromMap,
        ),
      ),
      sensitivity: pulumi.decodeOptionalInput(
        map['sensitivity'],
        pulumi.decodeString,
      ),
      usageOfAction: pulumi.decodeInput(
        map['usageOfAction'],
        pulumi.decodeString,
      ),
    );
  }
}
