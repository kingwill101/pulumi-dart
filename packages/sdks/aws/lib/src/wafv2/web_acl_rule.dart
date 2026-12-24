// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action.dart';
import 'web_acl_rule_captcha_config.dart';
import 'web_acl_rule_challenge_config.dart';
import 'web_acl_rule_override_action.dart';
import 'web_acl_rule_rule_label.dart';
import 'web_acl_rule_statement.dart';
import 'web_acl_rule_visibility_config.dart';

class const WebAclRule({
  /// Action that AWS WAF should take on a web request when it matches the rule's statement. This is used only for rules whose **statements do not reference a rule group**. See `action` for details.
  final pulumi.Input<WebAclRuleAction?>? action,

  /// Configuration for how AWS WAF handles CAPTCHA evaluations. See `captchaConfig` below for details.
  final pulumi.Input<WebAclRuleCaptchaConfig?>? captchaConfig,

  /// Configuration for how AWS WAF handles Challenge evaluations at the rule level. See `challengeConfig` below for details.
  final pulumi.Input<WebAclRuleChallengeConfig?>? challengeConfig,

  /// Friendly name of the rule. Note that the provider assumes that rules with names matching this pattern, `^ShieldMitigationRuleGroup_&lt;account-id&gt;_&lt;web-acl-guid&gt;_.*`, are AWS-added for [automatic application layer DDoS mitigation activities](https://docs.aws.amazon.com/waf/latest/developerguide/ddos-automatic-app-layer-response-rg.html). Such rules will be ignored by the provider unless you explicitly include them in your configuration (for example, by using the AWS CLI to discover their properties and creating matching configuration). However, since these rules are owned and managed by AWS, you may get permission errors.
  required final pulumi.Input<String> name,

  /// Override action to apply to the rules in a rule group. Used only for rule **statements that reference a rule group**, like `ruleGroupReferenceStatement` and `managedRuleGroupStatement`. See `overrideAction` below for details.
  final pulumi.Input<WebAclRuleOverrideAction?>? overrideAction,

  /// If you define more than one Rule in a WebACL, AWS WAF evaluates each request against the `rules` in order based on the value of `priority`. AWS WAF processes rules with lower priority first.
  required final pulumi.Input<int> priority,

  /// Labels to apply to web requests that match the rule match statement. See `ruleLabel` below for details.
  final pulumi.Input<List<WebAclRuleRuleLabel>?>? ruleLabels,

  /// AWS WAF processing statement for the rule, for example `byteMatchStatement` or `geoMatchStatement`. See `statement` below for details.
  required final pulumi.Input<WebAclRuleStatement> statement,

  /// Amazon CloudWatch metrics and web request sample collection configuration. See `visibilityConfig` below for details.
  required final pulumi.Input<WebAclRuleVisibilityConfig> visibilityConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'captchaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleCaptchaConfig,
            Map<String, dynamic>
          >(captchaConfig, (value) => value.toMap()),
      'challengeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleChallengeConfig,
            Map<String, dynamic>
          >(challengeConfig, (value) => value.toMap()),
      'name': name,
      'overrideAction':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleOverrideAction,
            Map<String, dynamic>
          >(overrideAction, (value) => value.toMap()),
      'priority': priority,
      'ruleLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleRuleLabel>,
            List<Map<String, dynamic>>
          >(
            ruleLabels,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleRuleLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statement':
          pulumi.Input.mapInputValue<WebAclRuleStatement, Map<String, dynamic>>(
            statement,
            (value) => value.toMap(),
          ),
      'visibilityConfig':
          pulumi.Input.mapInputValue<
            WebAclRuleVisibilityConfig,
            Map<String, dynamic>
          >(visibilityConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        WebAclRuleAction.fromMap,
      ),
      captchaConfig: pulumi.decodeOptionalObjectInput(
        map['captchaConfig'],
        WebAclRuleCaptchaConfig.fromMap,
      ),
      challengeConfig: pulumi.decodeOptionalObjectInput(
        map['challengeConfig'],
        WebAclRuleChallengeConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      overrideAction: pulumi.decodeOptionalObjectInput(
        map['overrideAction'],
        WebAclRuleOverrideAction.fromMap,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      ruleLabels: pulumi.decodeOptionalInput(
        map['ruleLabels'],
        (value) => pulumi.decodeObjectList(value, WebAclRuleRuleLabel.fromMap),
      ),
      statement: pulumi.decodeObjectInput(
        map['statement'],
        WebAclRuleStatement.fromMap,
      ),
      visibilityConfig: pulumi.decodeObjectInput(
        map['visibilityConfig'],
        WebAclRuleVisibilityConfig.fromMap,
      ),
    );
  }
}
