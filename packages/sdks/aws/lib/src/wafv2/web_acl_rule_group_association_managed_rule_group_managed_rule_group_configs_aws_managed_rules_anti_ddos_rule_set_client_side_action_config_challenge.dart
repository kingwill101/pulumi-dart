// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_anti_ddos_rule_set_client_side_action_config_challenge_exempt_uri_regular_expression.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallenge({
  /// Block for the list of the regular expressions to match against the web request URI, used to identify requests that can't handle a silent browser challenge. See below.
  final pulumi.Input<
    List<
      WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression
    >?
  >?
  exemptUriRegularExpressions,

  /// Sensitivity that the rule group rule ChallengeDDoSRequests uses when matching against the DDoS suspicion labeling on a request. Valid values are `LOW`, `MEDIUM` and `HIGH` (Default).
  final pulumi.Input<String?>? sensitivity,

  /// Configuration whether to use the `AWSManagedRulesAntiDDoSRuleSet` rules `ChallengeAllDuringEvent` and `ChallengeDDoSRequests` in the rule group evaluation. Valid values are `ENABLED` and `DISABLED`.
  required final pulumi.Input<String> usageOfAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exemptUriRegularExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression
            >,
            List<Map<String, dynamic>>
          >(
            exemptUriRegularExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression,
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
          WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression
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
