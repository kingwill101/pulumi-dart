// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flagship_flags_result_rule_condition.dart';
import 'get_flagship_flags_result_rule_rollout.dart';

class const GetFlagshipFlagsResultRule({
  /// Conditions the context must satisfy for this rule to match. An empty array matches all contexts.
  required final pulumi.Input<List<GetFlagshipFlagsResultRuleCondition>>
  conditions,

  /// Evaluation order; lower numbers are evaluated first. Must be unique across the flag's rules.
  required final pulumi.Input<int> priority,
  required final pulumi.Input<GetFlagshipFlagsResultRuleRollout> rollout,

  /// Variation served when this rule matches. Must be a key in `variations`.
  required final pulumi.Input<String> serveVariation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetFlagshipFlagsResultRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFlagshipFlagsResultRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'rollout':
          pulumi.Input.mapInputValue<
            GetFlagshipFlagsResultRuleRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
      'serveVariation': serveVariation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFlagshipFlagsResultRuleCondition.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rollout: pulumi.decodeObjectInput(
        map['rollout'],
        GetFlagshipFlagsResultRuleRollout.fromMap,
      ),
      serveVariation: pulumi.decodeInput(
        map['serveVariation'],
        pulumi.decodeString,
      ),
    );
  }
}
