// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_managed_rules_managed_rule_set_rule_group_override.dart';

class const PolicyManagedRulesManagedRuleSet({
  /// One or more `ruleGroupOverride` block defined below.
  final pulumi.Input<List<PolicyManagedRulesManagedRuleSetRuleGroupOverride>?>?
  ruleGroupOverrides,

  /// The rule set type. Possible values: `Microsoft_BotManagerRuleSet`, `Microsoft_DefaultRuleSet` and `OWASP`. Defaults to `OWASP`.
  final pulumi.Input<String?>? type,

  /// The rule set version. Possible values: `0.1`, `1.0`, `1.1`, `2.1`, `2.2`, `2.2.9`, `3.0`, `3.1` and `3.2`.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroupOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyManagedRulesManagedRuleSetRuleGroupOverride>,
            List<Map<String, dynamic>>
          >(
            ruleGroupOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyManagedRulesManagedRuleSetRuleGroupOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupOverrides: pulumi.decodeOptionalInput(
        map['ruleGroupOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyManagedRulesManagedRuleSetRuleGroupOverride.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
