// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_dry_run_spec_rule.dart';

class const PolicyDryRunSpec({
  /// (Output)
  /// An opaque tag indicating the current version of the policy, used for concurrency control. This field is ignored if used in a `CreatePolicy` request. When the policy` is returned from either a `GetPolicy` or a `ListPolicies` request, this `etag` indicates the version of the current policy to use when executing a read-modify-write loop. When the policy is returned from a `GetEffectivePolicy` request, the `etag` will be unset.
  final pulumi.Input<String?>? etag,

  /// Determines the inheritance behavior for this policy. If `inheritFromParent` is true, policy rules set higher up in the hierarchy (up to the closest root) are inherited and present in the effective policy. If it is false, then no rules are inherited, and this policy becomes the new root for evaluation. This field can be set only for policies which configure list constraints.
  final pulumi.Input<bool?>? inheritFromParent,

  /// Ignores policies set above this resource and restores the `constraintDefault` enforcement behavior of the specific constraint at this resource. This field can be set in policies for either list or boolean constraints. If set, `rules` must be empty and `inheritFromParent` must be set to false.
  final pulumi.Input<bool?>? reset,

  /// In policies for boolean constraints, the following requirements apply: - There must be one and only one policy rule where condition is unset. - Boolean policy rules with conditions must set `enforced` to the opposite of the policy rule without a condition. - During policy evaluation, policy rules with conditions that are true for a target resource take precedence.
  /// Structure is documented below.
  final pulumi.Input<List<PolicyDryRunSpecRule>?>? rules,

  /// (Output)
  /// Output only. The time stamp this was previously updated. This represents the last time a call to `CreatePolicy` or `UpdatePolicy` was made for that policy.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'inheritFromParent': ?inheritFromParent,
      'reset': ?reset,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyDryRunSpecRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyDryRunSpecRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      inheritFromParent: pulumi.decodeOptionalInput(
        map['inheritFromParent'],
        pulumi.decodeBool,
      ),
      reset: pulumi.decodeOptionalInput(map['reset'], pulumi.decodeBool),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, PolicyDryRunSpecRule.fromMap),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
