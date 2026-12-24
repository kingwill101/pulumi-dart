// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override_action_to_use_allow.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override_action_to_use_block.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override_action_to_use_captcha.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override_action_to_use_challenge.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override_action_to_use_count.dart';

class const WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUse({
  /// Allow the request. See Allow below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseAllow?
  >?
  allow,

  /// Block the request. See Block below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseBlock?
  >?
  block,

  /// Present a CAPTCHA challenge. See Captcha below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseCaptcha?
  >?
  captcha,

  /// Present a silent challenge. See Challenge below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseChallenge?
  >?
  challenge,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseCount?
  >?
  count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseAllow,
            Map<String, dynamic>
          >(allow, (value) => value.toMap()),
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'captcha':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseCaptcha,
            Map<String, dynamic>
          >(captcha, (value) => value.toMap()),
      'challenge':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseChallenge,
            Map<String, dynamic>
          >(challenge, (value) => value.toMap()),
      'count':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseCount,
            Map<String, dynamic>
          >(count, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalObjectInput(
        map['allow'],
        WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseAllow
            .fromMap,
      ),
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseBlock
            .fromMap,
      ),
      captcha: pulumi.decodeOptionalObjectInput(
        map['captcha'],
        WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseCaptcha
            .fromMap,
      ),
      challenge: pulumi.decodeOptionalObjectInput(
        map['challenge'],
        WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseChallenge
            .fromMap,
      ),
      count: pulumi.decodeOptionalObjectInput(
        map['count'],
        WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUseCount
            .fromMap,
      ),
    );
  }
}
