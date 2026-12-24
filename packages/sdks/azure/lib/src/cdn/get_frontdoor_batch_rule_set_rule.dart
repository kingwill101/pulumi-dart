// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_batch_rule_set_rule_action.dart';
import 'get_frontdoor_batch_rule_set_rule_condition.dart';

class const GetFrontdoorBatchRuleSetRule({
  /// An `actions` block as defined below.
  required final pulumi.Input<List<GetFrontdoorBatchRuleSetRuleAction>> actions,

  /// Whether the rules engine continues processing after this rule matches.
  required final pulumi.Input<String> behaviourOnMatch,

  /// A `conditions` block as defined below.
  required final pulumi.Input<List<GetFrontdoorBatchRuleSetRuleCondition>>
  conditions,

  /// The name of the Front Door Batch Rule Set.
  required final pulumi.Input<String> name,

  /// The order in which this rule is applied.
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'behaviourOnMatch': behaviourOnMatch,
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorBatchRuleSetRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorBatchRuleSetRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleAction.fromMap,
        ),
      ),
      behaviourOnMatch: pulumi.decodeInput(
        map['behaviourOnMatch'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRuleCondition.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
