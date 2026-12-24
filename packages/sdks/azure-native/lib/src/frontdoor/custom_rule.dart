// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_by_variable.dart';
import 'match_condition.dart';

/// Defines contents of a web application rule
class const CustomRule({
  /// Describes what action to be applied when rule matches.
  required final pulumi.Input<dynamic> action,

  /// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<dynamic>? enabledState,

  /// Describes the list of variables to group the rate limit requests
  final pulumi.Input<List<GroupByVariable>?>? groupBy,

  /// List of match conditions.
  required final pulumi.Input<List<MatchCondition>> matchConditions,

  /// Describes the name of the rule.
  final pulumi.Input<String?>? name,

  /// Describes priority of the rule. Rules with a lower value will be evaluated before rules with a higher value.
  required final pulumi.Input<int> priority,

  /// Time window for resetting the rate limit count. Default is 1 minute.
  final pulumi.Input<int?>? rateLimitDurationInMinutes,

  /// Number of allowed requests per client within the time window.
  final pulumi.Input<int?>? rateLimitThreshold,

  /// Describes type of rule.
  required final pulumi.Input<dynamic> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabledState': ?enabledState,
      'groupBy':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupByVariable>,
            List<Map<String, dynamic>>
          >(
            groupBy,
            (value) =>
                pulumi.Input.encodeList<GroupByVariable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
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
      'name': ?name,
      'priority': priority,
      'rateLimitDurationInMinutes': ?rateLimitDurationInMinutes,
      'rateLimitThreshold': ?rateLimitThreshold,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], (value) => value),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      groupBy: pulumi.decodeOptionalInput(
        map['groupBy'],
        (value) => pulumi.decodeObjectList(value, GroupByVariable.fromMap),
      ),
      matchConditions: pulumi.decodeInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(value, MatchCondition.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rateLimitDurationInMinutes: pulumi.decodeOptionalInput(
        map['rateLimitDurationInMinutes'],
        pulumi.decodeInt,
      ),
      rateLimitThreshold: pulumi.decodeOptionalInput(
        map['rateLimitThreshold'],
        pulumi.decodeInt,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], (value) => value),
    );
  }
}
