// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action.dart';
import 'criterion.dart';

/// A RouteMap Rule.
class const RouteMapRule({
  /// List of actions which will be applied on a match.
  final pulumi.Input<List<Action>?>? actions,

  /// List of matching criterion which will be applied to traffic.
  final pulumi.Input<List<Criterion>?>? matchCriteria,

  /// The unique name for the rule.
  final pulumi.Input<String?>? name,

  /// Next step after rule is evaluated. Current supported behaviors are 'Continue'(to next rule) and 'Terminate'.
  final pulumi.Input<dynamic>? nextStepIfMatched,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Action>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) => pulumi.Input.encodeList<Action, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'matchCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            List<Criterion>,
            List<Map<String, dynamic>>
          >(
            matchCriteria,
            (value) => pulumi.Input.encodeList<Criterion, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': ?name,
      'nextStepIfMatched': ?nextStepIfMatched,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, Action.fromMap),
      ),
      matchCriteria: pulumi.decodeOptionalInput(
        map['matchCriteria'],
        (value) => pulumi.decodeObjectList(value, Criterion.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextStepIfMatched: pulumi.decodeOptionalInput(
        map['nextStepIfMatched'],
        (value) => value,
      ),
    );
  }
}
