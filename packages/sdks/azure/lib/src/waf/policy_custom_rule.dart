// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_custom_rule_match_condition.dart';

class const PolicyCustomRule({
  /// Type of action. Possible values are `Allow`, `Block`, `JSChallenge` and `Log`.
  ///
  /// &gt; **Note:** If the `ruleType` is specified as `RateLimitRule`, the `Allow` is not supported.
  required final pulumi.Input<String> action,

  /// Describes if the policy is in enabled state or disabled state. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies what grouping the rate limit will count requests by. Possible values are `ClientAddr`, `ClientAddrXFFHeader`, `GeoLocation`, `GeoLocationXFFHeader` and `None`.
  final pulumi.Input<String?>? groupRateLimitBy,

  /// One or more `matchConditions` blocks as defined below.
  required final pulumi.Input<List<PolicyCustomRuleMatchCondition>>
  matchConditions,

  /// Gets name of the resource that is unique within a policy. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Describes priority of the rule. Rules with a lower value will be evaluated before rules with a higher value.
  required final pulumi.Input<int> priority,

  /// Specifies the duration at which the rate limit policy will be applied. Should be used with `RateLimitRule` rule type. Possible values are `FiveMins` and `OneMin`.
  final pulumi.Input<String?>? rateLimitDuration,

  /// Specifies the threshold value for the rate limit policy. Must be greater than or equal to 1 if provided.
  final pulumi.Input<int?>? rateLimitThreshold,

  /// Describes the type of rule. Possible values are `MatchRule`, `RateLimitRule` and `Invalid`.
  required final pulumi.Input<String> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabled': ?enabled,
      'groupRateLimitBy': ?groupRateLimitBy,
      'matchConditions':
          pulumi.Input.mapInputValue<
            List<PolicyCustomRuleMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyCustomRuleMatchCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'priority': priority,
      'rateLimitDuration': ?rateLimitDuration,
      'rateLimitThreshold': ?rateLimitThreshold,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      groupRateLimitBy: pulumi.decodeOptionalInput(
        map['groupRateLimitBy'],
        pulumi.decodeString,
      ),
      matchConditions: pulumi.decodeInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyCustomRuleMatchCondition.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rateLimitDuration: pulumi.decodeOptionalInput(
        map['rateLimitDuration'],
        pulumi.decodeString,
      ),
      rateLimitThreshold: pulumi.decodeOptionalInput(
        map['rateLimitThreshold'],
        pulumi.decodeInt,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
    );
  }
}
