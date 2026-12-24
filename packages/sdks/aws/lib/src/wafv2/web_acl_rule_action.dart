// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action_allow.dart';
import 'web_acl_rule_action_block.dart';
import 'web_acl_rule_action_captcha.dart';
import 'web_acl_rule_action_challenge.dart';
import 'web_acl_rule_action_count.dart';

class const WebAclRuleAction({
  /// Allow the request. See Allow below.
  final pulumi.Input<WebAclRuleActionAllow?>? allow,

  /// Block the request. See Block below.
  final pulumi.Input<WebAclRuleActionBlock?>? block,

  /// Present a CAPTCHA challenge. See Captcha below.
  final pulumi.Input<WebAclRuleActionCaptcha?>? captcha,

  /// Present a silent challenge. See Challenge below.
  final pulumi.Input<WebAclRuleActionChallenge?>? challenge,

  /// Count the request without blocking. See Count below.
  final pulumi.Input<WebAclRuleActionCount?>? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionAllow,
            Map<String, dynamic>
          >(allow, (value) => value.toMap()),
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'captcha':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionCaptcha,
            Map<String, dynamic>
          >(captcha, (value) => value.toMap()),
      'challenge':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionChallenge,
            Map<String, dynamic>
          >(challenge, (value) => value.toMap()),
      'count':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionCount,
            Map<String, dynamic>
          >(count, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalObjectInput(
        map['allow'],
        WebAclRuleActionAllow.fromMap,
      ),
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        WebAclRuleActionBlock.fromMap,
      ),
      captcha: pulumi.decodeOptionalObjectInput(
        map['captcha'],
        WebAclRuleActionCaptcha.fromMap,
      ),
      challenge: pulumi.decodeOptionalObjectInput(
        map['challenge'],
        WebAclRuleActionChallenge.fromMap,
      ),
      count: pulumi.decodeOptionalObjectInput(
        map['count'],
        WebAclRuleActionCount.fromMap,
      ),
    );
  }
}
