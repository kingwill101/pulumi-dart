// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_custom_rule_match_condition.dart';

class const FirewallPolicyCustomRule({
  /// The action to perform when the rule is matched. Possible values are `Allow`, `Block`, `Log`, or `Redirect`.
  required final pulumi.Input<String> action,

  /// Is the rule is enabled or disabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// One or more `matchCondition` block defined below. Can support up to `10` `matchCondition` blocks.
  final pulumi.Input<List<FirewallPolicyCustomRuleMatchCondition>?>?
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
            List<FirewallPolicyCustomRuleMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyCustomRuleMatchCondition,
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
          FirewallPolicyCustomRuleMatchCondition.fromMap,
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
