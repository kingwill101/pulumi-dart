// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_response.dart';
import 'criterion_response.dart';

/// A RouteMap Rule.
class const RouteMapRuleResponse({
  /// List of actions which will be applied on a match.
  final pulumi.Input<List<ActionResponse>?>? actions,

  /// List of matching criterion which will be applied to traffic.
  final pulumi.Input<List<CriterionResponse>?>? matchCriteria,

  /// The unique name for the rule.
  final pulumi.Input<String?>? name,

  /// Next step after rule is evaluated. Current supported behaviors are 'Continue'(to next rule) and 'Terminate'.
  final pulumi.Input<String?>? nextStepIfMatched,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<ActionResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'matchCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            List<CriterionResponse>,
            List<Map<String, dynamic>>
          >(
            matchCriteria,
            (value) =>
                pulumi.Input.encodeList<
                  CriterionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'nextStepIfMatched': ?nextStepIfMatched,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, ActionResponse.fromMap),
      ),
      matchCriteria: pulumi.decodeOptionalInput(
        map['matchCriteria'],
        (value) => pulumi.decodeObjectList(value, CriterionResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextStepIfMatched: pulumi.decodeOptionalInput(
        map['nextStepIfMatched'],
        pulumi.decodeString,
      ),
    );
  }
}
