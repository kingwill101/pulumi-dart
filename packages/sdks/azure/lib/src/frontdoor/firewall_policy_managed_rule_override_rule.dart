// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_managed_rule_override_rule_exclusion.dart';

class const FirewallPolicyManagedRuleOverrideRule({
  /// The action to be applied when the rule matches. Possible values are `Allow`, `Block`, `Log`, or `Redirect`.
  required final pulumi.Input<String> action,

  /// Is the managed rule override enabled or disabled. Defaults to `false`
  final pulumi.Input<bool?>? enabled,

  /// One or more `exclusion` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyManagedRuleOverrideRuleExclusion>?>?
  exclusions,

  /// Identifier for the managed rule.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'enabled': ?enabled,
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyManagedRuleOverrideRuleExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyManagedRuleOverrideRuleExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleId': ruleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyManagedRuleOverrideRuleExclusion.fromMap,
        ),
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
