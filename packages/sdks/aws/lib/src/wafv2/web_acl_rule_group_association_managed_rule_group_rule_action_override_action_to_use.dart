// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_rule_action_override_action_to_use_allow.dart';
import 'web_acl_rule_group_association_managed_rule_group_rule_action_override_action_to_use_block.dart';
import 'web_acl_rule_group_association_managed_rule_group_rule_action_override_action_to_use_captcha.dart';
import 'web_acl_rule_group_association_managed_rule_group_rule_action_override_action_to_use_challenge.dart';
import 'web_acl_rule_group_association_managed_rule_group_rule_action_override_action_to_use_count.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUse({
  /// Allow the request. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseAllow?
  >?
  allow,

  /// Block the request. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlock?
  >?
  block,

  /// Require CAPTCHA verification. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseCaptcha?
  >?
  captcha,

  /// Require challenge verification. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseChallenge?
  >?
  challenge,

  /// Count the request without taking action. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseCount?
  >?
  count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseAllow,
            Map<String, dynamic>
          >(allow, (value) => value.toMap()),
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'captcha':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseCaptcha,
            Map<String, dynamic>
          >(captcha, (value) => value.toMap()),
      'challenge':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseChallenge,
            Map<String, dynamic>
          >(challenge, (value) => value.toMap()),
      'count':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseCount,
            Map<String, dynamic>
          >(count, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalObjectInput(
        map['allow'],
        WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseAllow
            .fromMap,
      ),
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlock
            .fromMap,
      ),
      captcha: pulumi.decodeOptionalObjectInput(
        map['captcha'],
        WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseCaptcha
            .fromMap,
      ),
      challenge: pulumi.decodeOptionalObjectInput(
        map['challenge'],
        WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseChallenge
            .fromMap,
      ),
      count: pulumi.decodeOptionalObjectInput(
        map['count'],
        WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseCount
            .fromMap,
      ),
    );
  }
}
