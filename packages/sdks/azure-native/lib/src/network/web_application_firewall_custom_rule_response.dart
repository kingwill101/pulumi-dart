// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_by_user_session_response.dart';
import 'match_condition_response.dart';

/// Defines contents of a web application rule.
class const WebApplicationFirewallCustomRuleResponse({
  /// Type of Actions.
  required final pulumi.Input<String> action,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// List of user session identifier group by clauses.
  final pulumi.Input<List<GroupByUserSessionResponse>?>? groupByUserSession,

  /// List of match conditions.
  required final pulumi.Input<List<MatchConditionResponse>> matchConditions,

  /// The name of the resource that is unique within a policy. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the rule. Rules with a lower value will be evaluated before rules with a higher value.
  required final pulumi.Input<int> priority,

  /// Duration over which Rate Limit policy will be applied. Applies only when ruleType is RateLimitRule.
  final pulumi.Input<String?>? rateLimitDuration,

  /// Rate Limit threshold to apply in case ruleType is RateLimitRule. Must be greater than or equal to 1
  final pulumi.Input<int?>? rateLimitThreshold,

  /// The rule type.
  required final pulumi.Input<String> ruleType,

  /// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'etag': etag,
      'groupByUserSession':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupByUserSessionResponse>,
            List<Map<String, dynamic>>
          >(
            groupByUserSession,
            (value) =>
                pulumi.Input.encodeList<
                  GroupByUserSessionResponse,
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
      'rateLimitDuration': ?rateLimitDuration,
      'rateLimitThreshold': ?rateLimitThreshold,
      'ruleType': ruleType,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      groupByUserSession: pulumi.decodeOptionalInput(
        map['groupByUserSession'],
        (value) =>
            pulumi.decodeObjectList(value, GroupByUserSessionResponse.fromMap),
      ),
      matchConditions: pulumi.decodeInput(
        map['matchConditions'],
        (value) =>
            pulumi.decodeObjectList(value, MatchConditionResponse.fromMap),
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
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
