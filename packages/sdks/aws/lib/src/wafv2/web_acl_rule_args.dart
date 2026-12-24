// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action.dart';
import 'web_acl_rule_captcha_config.dart';
import 'web_acl_rule_challenge_config.dart';
import 'web_acl_rule_override_action.dart';
import 'web_acl_rule_rule_label.dart';
import 'web_acl_rule_statement.dart';
import 'web_acl_rule_timeouts.dart';
import 'web_acl_rule_visibility_config.dart';

/// {@template pulumi_wafv2_web_acl_rule_web_acl_rule_args_doc}
/// The set of arguments for WebAclRule.
/// {@endtemplate}
/// {@macro pulumi_wafv2_web_acl_rule_web_acl_rule_args_doc}
class const WebAclRuleArgs({
  /// Action to take when the rule matches. See Action below. Conflicts with `overrideAction`.
  final pulumi.Input<WebAclRuleAction?>? action,

  /// CAPTCHA configuration that overrides the web ACL level setting. See Captcha Config below.
  final pulumi.Input<WebAclRuleCaptchaConfig?>? captchaConfig,

  /// Challenge configuration that overrides the web ACL level setting. See Challenge Config below.
  final pulumi.Input<WebAclRuleChallengeConfig?>? challengeConfig,

  /// Name of the rule. Must be unique within the Web ACL.
  final pulumi.Input<String?>? name,

  /// Override action for managed rule groups. See Override Action below. Conflicts with `action`.
  final pulumi.Input<WebAclRuleOverrideAction?>? overrideAction,

  /// Rule priority. Rules with lower priority are evaluated first.
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Labels to apply to matching web requests. See Rule Label below.
  final pulumi.Input<List<WebAclRuleRuleLabel>?>? ruleLabels,

  /// Rule statement. See Statement below.
  final pulumi.Input<WebAclRuleStatement?>? statement,
  final pulumi.Input<WebAclRuleTimeouts?>? timeouts,

  /// CloudWatch metrics configuration. See Visibility Config below.
  final pulumi.Input<WebAclRuleVisibilityConfig?>? visibilityConfig,

  /// ARN of the Web ACL to add the rule to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> webAclArn,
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
      'name': ?name,
      'overrideAction':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleOverrideAction,
            Map<String, dynamic>
          >(overrideAction, (value) => value.toMap()),
      'priority': priority,
      'region': ?region,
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
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatement,
            Map<String, dynamic>
          >(statement, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'visibilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleVisibilityConfig,
            Map<String, dynamic>
          >(visibilityConfig, (value) => value.toMap()),
      'webAclArn': webAclArn,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrideAction: pulumi.decodeOptionalObjectInput(
        map['overrideAction'],
        WebAclRuleOverrideAction.fromMap,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleLabels: pulumi.decodeOptionalInput(
        map['ruleLabels'],
        (value) => pulumi.decodeObjectList(value, WebAclRuleRuleLabel.fromMap),
      ),
      statement: pulumi.decodeOptionalObjectInput(
        map['statement'],
        WebAclRuleStatement.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        WebAclRuleTimeouts.fromMap,
      ),
      visibilityConfig: pulumi.decodeOptionalObjectInput(
        map['visibilityConfig'],
        WebAclRuleVisibilityConfig.fromMap,
      ),
      webAclArn: pulumi.decodeInput(map['webAclArn'], pulumi.decodeString),
    );
  }
}
