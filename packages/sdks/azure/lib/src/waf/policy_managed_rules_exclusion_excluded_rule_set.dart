// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_managed_rules_exclusion_excluded_rule_set_rule_group.dart';

class const PolicyManagedRulesExclusionExcludedRuleSet({
  /// One or more `ruleGroup` block defined below.
  final pulumi.Input<
    List<PolicyManagedRulesExclusionExcludedRuleSetRuleGroup>?
  >?
  ruleGroups,

  /// The rule set type. Possible values are `Microsoft_DefaultRuleSet`, `Microsoft_BotManagerRuleSet` and `OWASP`. Defaults to `OWASP`.
  final pulumi.Input<String?>? type,

  /// The rule set version. Possible values are `1.0`, `1.1` (for rule set type `Microsoft_BotManagerRuleSet`), `2.1`, `2.2` (for rule set type `Microsoft_DefaultRuleSet`) and `3.2` (for rule set type `OWASP`). Defaults to `3.2`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyManagedRulesExclusionExcludedRuleSetRuleGroup>,
            List<Map<String, dynamic>>
          >(
            ruleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyManagedRulesExclusionExcludedRuleSetRuleGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroups: pulumi.decodeOptionalInput(
        map['ruleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyManagedRulesExclusionExcludedRuleSetRuleGroup.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
