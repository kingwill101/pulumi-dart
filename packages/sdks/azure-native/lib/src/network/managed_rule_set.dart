// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_group_override.dart';

/// Defines a managed rule set.
class const ManagedRuleSet({
  /// Defines the rule group overrides to apply to the rule set.
  final pulumi.Input<List<ManagedRuleGroupOverride>?>? ruleGroupOverrides,

  /// Defines the rule set type to use.
  required final pulumi.Input<String> ruleSetType,

  /// Defines the version of the rule set to use.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroupOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleGroupOverride>,
            List<Map<String, dynamic>>
          >(
            ruleGroupOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleGroupOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSetType': ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupOverrides: pulumi.decodeOptionalInput(
        map['ruleGroupOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedRuleGroupOverride.fromMap),
      ),
      ruleSetType: pulumi.decodeInput(map['ruleSetType'], pulumi.decodeString),
      ruleSetVersion: pulumi.decodeInput(
        map['ruleSetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
