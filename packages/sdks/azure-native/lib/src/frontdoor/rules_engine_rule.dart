// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_engine_action.dart';
import 'rules_engine_match_condition.dart';

/// Contains a list of match conditions, and an action on how to modify the request/response. If multiple rules match, the actions from one rule that conflict with a previous rule overwrite for a singular action, or append in the case of headers manipulation.
class const RulesEngineRule({
  /// Actions to perform on the request and response if all of the match conditions are met.
  required final pulumi.Input<RulesEngineAction> action,

  /// A list of match conditions that must meet in order for the actions of this rule to run. Having no match conditions means the actions will always run.
  final pulumi.Input<List<RulesEngineMatchCondition>?>? matchConditions,

  /// If this rule is a match should the rules engine continue running the remaining rules or stop. If not present, defaults to Continue.
  final pulumi.Input<dynamic>? matchProcessingBehavior,

  /// A name to refer to this specific rule.
  required final pulumi.Input<String> name,

  /// A priority assigned to this rule.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<RulesEngineAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesEngineMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  RulesEngineMatchCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchProcessingBehavior': ?matchProcessingBehavior,
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RulesEngineAction.fromMap,
      ),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) =>
            pulumi.decodeObjectList(value, RulesEngineMatchCondition.fromMap),
      ),
      matchProcessingBehavior: pulumi.decodeOptionalInput(
        map['matchProcessingBehavior'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
