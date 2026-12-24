// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_anti_ddos_rule_set_client_side_action_config_challenge.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfig({
  /// Configuration for the use of the `AWSManagedRulesAntiDDoSRuleSet` rules `ChallengeAllDuringEvent` and `ChallengeDDoSRequests`. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallenge?
  >?
  challenge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'challenge':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallenge,
            Map<String, dynamic>
          >(challenge, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      challenge: pulumi.decodeOptionalObjectInput(
        map['challenge'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallenge
            .fromMap,
      ),
    );
  }
}
