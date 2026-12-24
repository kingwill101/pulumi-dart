// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_map_rule_action.dart';
import 'route_map_rule_match_criterion.dart';

class const RouteMapRule({
  /// An `action` block as defined below.
  final pulumi.Input<List<RouteMapRuleAction>?>? actions,

  /// A `matchCriterion` block as defined below.
  final pulumi.Input<List<RouteMapRuleMatchCriterion>?>? matchCriterions,

  /// The unique name for the rule.
  required final pulumi.Input<String> name,

  /// The next step after the rule is evaluated. Possible values are `Continue`, `Terminate` and `Unknown`. Defaults to `Unknown`.
  final pulumi.Input<String?>? nextStepIfMatched,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteMapRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  RouteMapRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchCriterions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteMapRuleMatchCriterion>,
            List<Map<String, dynamic>>
          >(
            matchCriterions,
            (value) =>
                pulumi.Input.encodeList<
                  RouteMapRuleMatchCriterion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nextStepIfMatched': ?nextStepIfMatched,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, RouteMapRuleAction.fromMap),
      ),
      matchCriterions: pulumi.decodeOptionalInput(
        map['matchCriterions'],
        (value) =>
            pulumi.decodeObjectList(value, RouteMapRuleMatchCriterion.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextStepIfMatched: pulumi.decodeOptionalInput(
        map['nextStepIfMatched'],
        pulumi.decodeString,
      ),
    );
  }
}
