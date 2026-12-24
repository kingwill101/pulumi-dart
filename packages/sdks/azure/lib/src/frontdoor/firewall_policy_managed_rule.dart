// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_managed_rule_exclusion.dart';
import 'firewall_policy_managed_rule_override.dart';

class const FirewallPolicyManagedRule({
  /// One or more `exclusion` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyManagedRuleExclusion>?>? exclusions,

  /// One or more `override` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyManagedRuleOverride>?>? overrides,

  /// The name of the managed rule to use with this resource.
  required final pulumi.Input<String> type,

  /// The version on the managed rule to use with this resource.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyManagedRuleExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyManagedRuleExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyManagedRuleOverride>,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyManagedRuleOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyManagedRuleExclusion.fromMap,
        ),
      ),
      overrides: pulumi.decodeOptionalInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyManagedRuleOverride.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
