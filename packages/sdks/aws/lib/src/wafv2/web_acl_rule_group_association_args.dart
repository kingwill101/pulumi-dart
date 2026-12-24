// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group.dart';
import 'web_acl_rule_group_association_rule_group_reference.dart';
import 'web_acl_rule_group_association_timeouts.dart';
import 'web_acl_rule_group_association_visibility_config.dart';

/// {@template pulumi_wafv2_web_acl_rule_group_association_web_acl_rule_group_association_args_doc}
/// The set of arguments for WebAclRuleGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_wafv2_web_acl_rule_group_association_web_acl_rule_group_association_args_doc}
class const WebAclRuleGroupAssociationArgs({
  /// Managed Rule Group configuration. One of `ruleGroupReference` or `managedRuleGroup` is required. Conflicts with `ruleGroupReference`. See below.
  final pulumi.Input<WebAclRuleGroupAssociationManagedRuleGroup?>?
  managedRuleGroup,

  /// Override action for the rule group. Valid values are `none` and `count`. Defaults to `none`. When set to `count`, the actions defined in the rule group rules are overridden to count matches instead of blocking or allowing requests.
  final pulumi.Input<String?>? overrideAction,

  /// Priority of the rule within the Web ACL. Rules are evaluated in order of priority, with lower numbers evaluated first.
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Custom Rule Group reference configuration. One of `ruleGroupReference` or `managedRuleGroup` is required. Conflicts with `managedRuleGroup`. See below.
  final pulumi.Input<WebAclRuleGroupAssociationRuleGroupReference?>?
  ruleGroupReference,

  /// Name of the rule to create in the Web ACL that references the rule group. Must be between 1 and 128 characters.
  required final pulumi.Input<String> ruleName,
  final pulumi.Input<WebAclRuleGroupAssociationTimeouts?>? timeouts,

  /// Configuration for Amazon CloudWatch metrics and web request sample collection. See below.
  final pulumi.Input<WebAclRuleGroupAssociationVisibilityConfig?>?
  visibilityConfig,

  /// ARN of the Web ACL to associate the Rule Group with.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> webAclArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRuleGroup':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroup,
            Map<String, dynamic>
          >(managedRuleGroup, (value) => value.toMap()),
      'overrideAction': ?overrideAction,
      'priority': priority,
      'region': ?region,
      'ruleGroupReference':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationRuleGroupReference,
            Map<String, dynamic>
          >(ruleGroupReference, (value) => value.toMap()),
      'ruleName': ruleName,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'visibilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationVisibilityConfig,
            Map<String, dynamic>
          >(visibilityConfig, (value) => value.toMap()),
      'webAclArn': webAclArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedRuleGroup: pulumi.decodeOptionalObjectInput(
        map['managedRuleGroup'],
        WebAclRuleGroupAssociationManagedRuleGroup.fromMap,
      ),
      overrideAction: pulumi.decodeOptionalInput(
        map['overrideAction'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleGroupReference: pulumi.decodeOptionalObjectInput(
        map['ruleGroupReference'],
        WebAclRuleGroupAssociationRuleGroupReference.fromMap,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        WebAclRuleGroupAssociationTimeouts.fromMap,
      ),
      visibilityConfig: pulumi.decodeOptionalObjectInput(
        map['visibilityConfig'],
        WebAclRuleGroupAssociationVisibilityConfig.fromMap,
      ),
      webAclArn: pulumi.decodeInput(map['webAclArn'], pulumi.decodeString),
    );
  }
}
