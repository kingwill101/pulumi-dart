// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action.dart';
import 'rule_group_rule_captcha_config.dart';
import 'rule_group_rule_rule_label.dart';
import 'rule_group_rule_statement.dart';
import 'rule_group_rule_visibility_config.dart';

class const RuleGroupRule({
  /// Action that AWS WAF should take on a web request when it matches the rule's statement. Settings at the `aws.wafv2.WebAcl` level can override the rule action setting. See Action below for details.
  required final pulumi.Input<RuleGroupRuleAction> action,

  /// Configuration for how AWS WAF handles CAPTCHA evaluations. See Captcha Configuration below for details.
  final pulumi.Input<RuleGroupRuleCaptchaConfig?>? captchaConfig,

  /// Friendly name of the rule.
  required final pulumi.Input<String> name,

  /// If you define more than one Rule in a WebACL, AWS WAF evaluates each request against the `rules` in order based on the value of `priority`. AWS WAF processes rules with lower priority first.
  required final pulumi.Input<int> priority,

  /// Labels to apply to web requests that match the rule match statement. See Rule Label below for details.
  final pulumi.Input<List<RuleGroupRuleRuleLabel>?>? ruleLabels,

  /// AWS WAF processing statement for the rule, for example `byteMatchStatement` or `geoMatchStatement`. See Statement below for details.
  required final pulumi.Input<RuleGroupRuleStatement> statement,

  /// Amazon CloudWatch metrics and web request sample collection configuration. See Visibility Configuration below for details.
  required final pulumi.Input<RuleGroupRuleVisibilityConfig> visibilityConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<RuleGroupRuleAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'captchaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleCaptchaConfig,
            Map<String, dynamic>
          >(captchaConfig, (value) => value.toMap()),
      'name': name,
      'priority': priority,
      'ruleLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRuleRuleLabel>,
            List<Map<String, dynamic>>
          >(
            ruleLabels,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleRuleLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statement':
          pulumi.Input.mapInputValue<
            RuleGroupRuleStatement,
            Map<String, dynamic>
          >(statement, (value) => value.toMap()),
      'visibilityConfig':
          pulumi.Input.mapInputValue<
            RuleGroupRuleVisibilityConfig,
            Map<String, dynamic>
          >(visibilityConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RuleGroupRuleAction.fromMap,
      ),
      captchaConfig: pulumi.decodeOptionalObjectInput(
        map['captchaConfig'],
        RuleGroupRuleCaptchaConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      ruleLabels: pulumi.decodeOptionalInput(
        map['ruleLabels'],
        (value) =>
            pulumi.decodeObjectList(value, RuleGroupRuleRuleLabel.fromMap),
      ),
      statement: pulumi.decodeObjectInput(
        map['statement'],
        RuleGroupRuleStatement.fromMap,
      ),
      visibilityConfig: pulumi.decodeObjectInput(
        map['visibilityConfig'],
        RuleGroupRuleVisibilityConfig.fromMap,
      ),
    );
  }
}
