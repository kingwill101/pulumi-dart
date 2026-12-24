// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_by_variable_response.dart';
import 'match_condition_response.dart';

/// Defines contents of a web application rule
class const CustomRuleResponse({
  /// Describes what action to be applied when rule matches.
  required final pulumi.Input<String> action,

  /// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<String?>? enabledState,

  /// Describes the list of variables to group the rate limit requests
  final pulumi.Input<List<GroupByVariableResponse>?>? groupBy,

  /// List of match conditions.
  required final pulumi.Input<List<MatchConditionResponse>> matchConditions,

  /// Describes the name of the rule.
  final pulumi.Input<String?>? name,

  /// Describes priority of the rule. Rules with a lower value will be evaluated before rules with a higher value.
  required final pulumi.Input<int> priority,

  /// Time window for resetting the rate limit count. Default is 1 minute.
  final pulumi.Input<int?>? rateLimitDurationInMinutes,

  /// Number of allowed requests per client within the time window.
  final pulumi.Input<int?>? rateLimitThreshold,

  /// Describes type of rule.
  required final pulumi.Input<String> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabledState': ?enabledState,
      'groupBy':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupByVariableResponse>,
            List<Map<String, dynamic>>
          >(
            groupBy,
            (value) =>
                pulumi.Input.encodeList<
                  GroupByVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'name': ?name,
      'priority': priority,
      'rateLimitDurationInMinutes': ?rateLimitDurationInMinutes,
      'rateLimitThreshold': ?rateLimitThreshold,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        pulumi.decodeString,
      ),
      groupBy: pulumi.decodeOptionalInput(
        map['groupBy'],
        (value) =>
            pulumi.decodeObjectList(value, GroupByVariableResponse.fromMap),
      ),
      matchConditions: pulumi.decodeInput(
        map['matchConditions'],
        (value) =>
            pulumi.decodeObjectList(value, MatchConditionResponse.fromMap),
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
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
    );
  }
}
