// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'match_condition.dart';

/// Defines a rate limiting rule that can be included in a waf policy
class const RateLimitRule({
  /// Describes what action to be applied when rule matches
  required final pulumi.Input<dynamic> action,

  /// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<dynamic>? enabledState,

  /// List of match conditions.
  required final pulumi.Input<List<MatchCondition>> matchConditions,

  /// Defines the name of the custom rule
  required final pulumi.Input<String> name,

  /// Defines in what order this rule be evaluated in the overall list of custom rules
  required final pulumi.Input<int> priority,

  /// Defines rate limit duration. Default is 1 minute.
  required final pulumi.Input<int> rateLimitDurationInMinutes,

  /// Defines rate limit threshold.
  required final pulumi.Input<int> rateLimitThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabledState': ?enabledState,
      'matchConditions':
          pulumi.Input.mapInputValue<
            List<MatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<MatchCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
      'priority': priority,
      'rateLimitDurationInMinutes': rateLimitDurationInMinutes,
      'rateLimitThreshold': rateLimitThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], (value) => value),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      matchConditions: pulumi.decodeInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(value, MatchCondition.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rateLimitDurationInMinutes: pulumi.decodeInput(
        map['rateLimitDurationInMinutes'],
        pulumi.decodeInt,
      ),
      rateLimitThreshold: pulumi.decodeInput(
        map['rateLimitThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
