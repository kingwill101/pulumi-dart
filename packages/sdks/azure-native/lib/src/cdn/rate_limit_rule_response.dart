// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'match_condition_response.dart';

/// Defines a rate limiting rule that can be included in a waf policy
class const RateLimitRuleResponse({
  /// Describes what action to be applied when rule matches
  required final pulumi.Input<String> action,

  /// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<String?>? enabledState,

  /// List of match conditions.
  required final pulumi.Input<List<MatchConditionResponse>> matchConditions,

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
            List<MatchConditionResponse>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  MatchConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'priority': priority,
      'rateLimitDurationInMinutes': rateLimitDurationInMinutes,
      'rateLimitThreshold': rateLimitThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        pulumi.decodeString,
      ),
      matchConditions: pulumi.decodeInput(
        map['matchConditions'],
        (value) =>
            pulumi.decodeObjectList(value, MatchConditionResponse.fromMap),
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
