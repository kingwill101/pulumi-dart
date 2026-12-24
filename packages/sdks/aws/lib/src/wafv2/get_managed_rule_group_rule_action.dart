// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action_allow.dart';
import 'get_managed_rule_group_rule_action_block.dart';
import 'get_managed_rule_group_rule_action_captcha.dart';
import 'get_managed_rule_group_rule_action_challenge.dart';
import 'get_managed_rule_group_rule_action_count.dart';

class const GetManagedRuleGroupRuleAction({
  /// Rule action that allows the request. See `allow` Block for details.
  required final pulumi.Input<List<GetManagedRuleGroupRuleActionAllow>> allows,

  /// Rule action that blocks the request. See `block` Block for details.
  required final pulumi.Input<List<GetManagedRuleGroupRuleActionBlock>> blocks,

  /// Rule action that requires CAPTCHA verification. See `captcha` Block for details.
  required final pulumi.Input<List<GetManagedRuleGroupRuleActionCaptcha>>
  captchas,

  /// Rule action that requires challenge verification. See `challenge` Block for details.
  required final pulumi.Input<List<GetManagedRuleGroupRuleActionChallenge>>
  challenges,

  /// Rule action that counts the request without taking other action. See `count` Block for details.
  required final pulumi.Input<List<GetManagedRuleGroupRuleActionCount>> counts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allows':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionAllow>,
            List<Map<String, dynamic>>
          >(
            allows,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionAllow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'blocks':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionBlock>,
            List<Map<String, dynamic>>
          >(
            blocks,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'captchas':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionCaptcha>,
            List<Map<String, dynamic>>
          >(
            captchas,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionCaptcha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'challenges':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionChallenge>,
            List<Map<String, dynamic>>
          >(
            challenges,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionChallenge,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'counts':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionCount>,
            List<Map<String, dynamic>>
          >(
            counts,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionCount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allows: pulumi.decodeInput(
        map['allows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionAllow.fromMap,
        ),
      ),
      blocks: pulumi.decodeInput(
        map['blocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionBlock.fromMap,
        ),
      ),
      captchas: pulumi.decodeInput(
        map['captchas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionCaptcha.fromMap,
        ),
      ),
      challenges: pulumi.decodeInput(
        map['challenges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionChallenge.fromMap,
        ),
      ),
      counts: pulumi.decodeInput(
        map['counts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionCount.fromMap,
        ),
      ),
    );
  }
}
