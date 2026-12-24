// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_overrides_category.dart';
import 'get_ruleset_rule_action_parameters_overrides_rule.dart';

class const GetRulesetRuleActionParametersOverrides({
  /// An action to override all rules with. This option has lower precedence than rule and category overrides.
  required final pulumi.Input<String> action,

  /// A list of category-level overrides. This option has the second-highest precedence after rule-level overrides.
  required final pulumi.Input<
    List<GetRulesetRuleActionParametersOverridesCategory>
  >
  categories,

  /// Whether to enable execution of all rules. This option has lower precedence than rule and category overrides.
  required final pulumi.Input<bool> enabled,

  /// A list of rule-level overrides. This option has the highest precedence.
  required final pulumi.Input<List<GetRulesetRuleActionParametersOverridesRule>>
  rules,

  /// A sensitivity level to set for all rules. This option has lower precedence than rule and category overrides and is only applicable for DDoS phases.
  /// Available values: "default", "medium", "low", "eoff".
  required final pulumi.Input<String> sensitivityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'categories':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersOverridesCategory>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersOverridesCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersOverridesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersOverridesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitivityLevel': sensitivityLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersOverridesCategory.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersOverridesRule.fromMap,
        ),
      ),
      sensitivityLevel: pulumi.decodeInput(
        map['sensitivityLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
