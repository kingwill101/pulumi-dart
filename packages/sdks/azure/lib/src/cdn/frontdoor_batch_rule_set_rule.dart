// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_batch_rule_set_rule_actions.dart';
import 'frontdoor_batch_rule_set_rule_conditions.dart';

class const FrontdoorBatchRuleSetRule({
  /// An `actions` block as defined below.
  required final pulumi.Input<FrontdoorBatchRuleSetRuleActions> actions,

  /// The behaviour on a condition match. Possible values are `Continue` and `Stop`. Defaults to `Continue`.
  final pulumi.Input<String?>? behaviourOnMatch,

  /// A `conditions` block as defined below.
  final pulumi.Input<FrontdoorBatchRuleSetRuleConditions?>? conditions,

  /// The name which should be used for this Front Door Batch Rule.
  ///
  /// &gt; **Note:** `name` must be between `1` and `260` characters in length, begin with a letter, and may contain only letters and numbers.
  required final pulumi.Input<String> name,

  /// The order in which this rule will be applied for the Front Door Endpoint. Rules with a lesser `order` value are applied before rules with a greater `order` value. Possible values are `0` or greater.
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            FrontdoorBatchRuleSetRuleActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'behaviourOnMatch': ?behaviourOnMatch,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorBatchRuleSetRuleConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'name': name,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        FrontdoorBatchRuleSetRuleActions.fromMap,
      ),
      behaviourOnMatch: pulumi.decodeOptionalInput(
        map['behaviourOnMatch'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        FrontdoorBatchRuleSetRuleConditions.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
