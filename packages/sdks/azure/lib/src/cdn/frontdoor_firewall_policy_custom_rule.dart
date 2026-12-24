// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_firewall_policy_custom_rule_match_condition.dart';

class const FrontdoorFirewallPolicyCustomRule({
  /// The action to perform when the rule is matched. Possible values are `Allow`, `Block`, `Log`, `Redirect`, `JSChallenge`, or `CAPTCHA`.
  ///
  /// &gt; **Note:** Setting the `action` field to `JSChallenge` or `CAPTCHA` is currently in **PREVIEW**. Please see the [Supplemental Terms of Use for Microsoft Azure Previews](https://azure.microsoft.com/support/legal/preview-supplemental-terms/) for legal terms that apply to Azure features that are in beta, preview, or otherwise not yet released into general availability.
  required final pulumi.Input<String> action,

  /// Is the rule is enabled or disabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// One or more `matchCondition` block defined below. Can support up to `10` `matchCondition` blocks.
  final pulumi.Input<List<FrontdoorFirewallPolicyCustomRuleMatchCondition>?>?
  matchConditions,

  /// Gets name of the resource that is unique within a policy. This name can be used to access the resource.
  required final pulumi.Input<String> name,

  /// The priority of the rule. Rules with a lower value will be evaluated before rules with a higher value. Defaults to `1`.
  final pulumi.Input<int?>? priority,

  /// The rate limit duration in minutes. Defaults to `1`.
  final pulumi.Input<int?>? rateLimitDurationInMinutes,

  /// The rate limit threshold. Defaults to `10`.
  final pulumi.Input<int?>? rateLimitThreshold,

  /// The type of rule. Possible values are `MatchRule` or `RateLimitRule`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabled': ?enabled,
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorFirewallPolicyCustomRuleMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorFirewallPolicyCustomRuleMatchCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'priority': ?priority,
      'rateLimitDurationInMinutes': ?rateLimitDurationInMinutes,
      'rateLimitThreshold': ?rateLimitThreshold,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorFirewallPolicyCustomRuleMatchCondition.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      rateLimitDurationInMinutes: pulumi.decodeOptionalInput(
        map['rateLimitDurationInMinutes'],
        pulumi.decodeInt,
      ),
      rateLimitThreshold: pulumi.decodeOptionalInput(
        map['rateLimitThreshold'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
