// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action_allow.dart';
import 'rule_group_rule_action_block.dart';
import 'rule_group_rule_action_captcha.dart';
import 'rule_group_rule_action_challenge.dart';
import 'rule_group_rule_action_count.dart';
import 'rule_group_rule_action_monetize.dart';

class const RuleGroupRuleAction({
  /// Instructs AWS WAF to allow the web request. See Allow below for details.
  final pulumi.Input<RuleGroupRuleActionAllow?>? allow,

  /// Instructs AWS WAF to block the web request. See Block below for details.
  final pulumi.Input<RuleGroupRuleActionBlock?>? block,

  /// Instructs AWS WAF to run a `CAPTCHA` check against the web request. See Captcha below for details.
  final pulumi.Input<RuleGroupRuleActionCaptcha?>? captcha,

  /// Instructs AWS WAF to run a check against the request to verify that the request is coming from a legitimate client session. See Challenge below for details.
  final pulumi.Input<RuleGroupRuleActionChallenge?>? challenge,

  /// Instructs AWS WAF to count the web request and allow it. See Count below for details.
  final pulumi.Input<RuleGroupRuleActionCount?>? count,

  /// Instructs AWS WAF to monetize the web request, charging per request according to the rule group's `monetizationConfig`. See Monetize below for details.
  final pulumi.Input<RuleGroupRuleActionMonetize?>? monetize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionAllow,
            Map<String, dynamic>
          >(allow, (value) => value.toMap()),
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'captcha':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionCaptcha,
            Map<String, dynamic>
          >(captcha, (value) => value.toMap()),
      'challenge':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionChallenge,
            Map<String, dynamic>
          >(challenge, (value) => value.toMap()),
      'count':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionCount,
            Map<String, dynamic>
          >(count, (value) => value.toMap()),
      'monetize':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionMonetize,
            Map<String, dynamic>
          >(monetize, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalObjectInput(
        map['allow'],
        RuleGroupRuleActionAllow.fromMap,
      ),
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        RuleGroupRuleActionBlock.fromMap,
      ),
      captcha: pulumi.decodeOptionalObjectInput(
        map['captcha'],
        RuleGroupRuleActionCaptcha.fromMap,
      ),
      challenge: pulumi.decodeOptionalObjectInput(
        map['challenge'],
        RuleGroupRuleActionChallenge.fromMap,
      ),
      count: pulumi.decodeOptionalObjectInput(
        map['count'],
        RuleGroupRuleActionCount.fromMap,
      ),
      monetize: pulumi.decodeOptionalObjectInput(
        map['monetize'],
        RuleGroupRuleActionMonetize.fromMap,
      ),
    );
  }
}
