// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_engine_rule_action.dart';
import 'rules_engine_rule_match_condition.dart';

class const RulesEngineRule({
  /// An `action` block as defined below.
  final pulumi.Input<RulesEngineRuleAction?>? action,

  /// One or more `matchCondition` block as defined below.
  final pulumi.Input<List<RulesEngineRuleMatchCondition>?>? matchConditions,

  /// The name of the rule.
  required final pulumi.Input<String> name,

  /// Priority of the rule, must be unique per rules engine definition.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            RulesEngineRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesEngineRuleMatchCondition>,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  RulesEngineRuleMatchCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        RulesEngineRuleAction.fromMap,
      ),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesEngineRuleMatchCondition.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
