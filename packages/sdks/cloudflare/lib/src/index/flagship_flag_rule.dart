// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flagship_flag_rule_condition.dart';
import 'flagship_flag_rule_rollout.dart';

class const FlagshipFlagRule({
  /// Conditions the context must satisfy for this rule to match. An empty array matches all contexts.
  required final pulumi.Input<List<FlagshipFlagRuleCondition>> conditions,

  /// Evaluation order; lower numbers are evaluated first. Must be unique across the flag's rules.
  required final pulumi.Input<int> priority,
  final pulumi.Input<FlagshipFlagRuleRollout?>? rollout,

  /// Variation served when this rule matches. Must be a key in `variations`.
  required final pulumi.Input<String> serveVariation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<FlagshipFlagRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  FlagshipFlagRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'rollout':
          ?pulumi.Input.mapOptionalInputValue<
            FlagshipFlagRuleRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
      'serveVariation': serveVariation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, FlagshipFlagRuleCondition.fromMap),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rollout: pulumi.decodeOptionalObjectInput(
        map['rollout'],
        FlagshipFlagRuleRollout.fromMap,
      ),
      serveVariation: pulumi.decodeInput(
        map['serveVariation'],
        pulumi.decodeString,
      ),
    );
  }
}
