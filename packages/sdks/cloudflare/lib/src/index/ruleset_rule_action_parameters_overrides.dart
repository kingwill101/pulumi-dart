// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_overrides_category.dart';
import 'ruleset_rule_action_parameters_overrides_rule.dart';

class const RulesetRuleActionParametersOverrides({
  /// An action to override all rules with. This option has lower precedence than rule and category overrides.
  final pulumi.Input<String?>? action,

  /// A list of category-level overrides. This option has the second-highest precedence after rule-level overrides.
  final pulumi.Input<List<RulesetRuleActionParametersOverridesCategory>?>?
  categories,

  /// Whether to enable execution of all rules. This option has lower precedence than rule and category overrides.
  final pulumi.Input<bool?>? enabled,

  /// A list of rule-level overrides. This option has the highest precedence.
  final pulumi.Input<List<RulesetRuleActionParametersOverridesRule>?>? rules,

  /// A sensitivity level to set for all rules. This option has lower precedence than rule and category overrides and is only applicable for DDoS phases.
  /// Available values: "default", "medium", "low", "eoff".
  final pulumi.Input<String?>? sensitivityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersOverridesCategory>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersOverridesCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersOverridesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersOverridesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitivityLevel': ?sensitivityLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersOverridesCategory.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersOverridesRule.fromMap,
        ),
      ),
      sensitivityLevel: pulumi.decodeOptionalInput(
        map['sensitivityLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
