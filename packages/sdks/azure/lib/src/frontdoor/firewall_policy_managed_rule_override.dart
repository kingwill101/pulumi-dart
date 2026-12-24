// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_managed_rule_override_exclusion.dart';
import 'firewall_policy_managed_rule_override_rule.dart';

class const FirewallPolicyManagedRuleOverride({
  /// One or more `exclusion` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyManagedRuleOverrideExclusion>?>?
  exclusions,

  /// The managed rule group to override.
  required final pulumi.Input<String> ruleGroupName,

  /// One or more `rule` blocks as defined below. If none are specified, all of the rules in the group will be disabled.
  final pulumi.Input<List<FirewallPolicyManagedRuleOverrideRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyManagedRuleOverrideExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyManagedRuleOverrideExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleGroupName': ruleGroupName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyManagedRuleOverrideRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyManagedRuleOverrideRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyManagedRuleOverrideExclusion.fromMap,
        ),
      ),
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyManagedRuleOverrideRule.fromMap,
        ),
      ),
    );
  }
}
