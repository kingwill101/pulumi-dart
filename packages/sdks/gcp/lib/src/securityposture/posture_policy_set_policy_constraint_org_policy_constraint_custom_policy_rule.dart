// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_constraint_org_policy_constraint_custom_policy_rule_condition.dart';
import 'posture_policy_set_policy_constraint_org_policy_constraint_custom_policy_rule_values.dart';

class const PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRule({
  /// Setting this to true means that all values are allowed. This field can be set only in policies for list constraints.
  final pulumi.Input<bool?>? allowAll,

  /// Represents a textual expression in the Common Expression Language (CEL) syntax. CEL is a C-like expression language.
  /// This page details the objects and attributes that are used to the build the CEL expressions for
  /// custom access levels - https://cloud.google.com/access-context-manager/docs/custom-access-level-spec.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleCondition?
  >?
  condition,

  /// Setting this to true means that all values are denied. This field can be set only in policies for list constraints.
  final pulumi.Input<bool?>? denyAll,

  /// If `true`, then the policy is enforced. If `false`, then any configuration is acceptable.
  /// This field can be set only in policies for boolean constraints.
  final pulumi.Input<bool?>? enforce,

  /// List of values to be used for this policy rule. This field can be set only in policies for list constraints.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleValues?
  >?
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAll': ?allowAll,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'denyAll': ?denyAll,
      'enforce': ?enforce,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleValues,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAll: pulumi.decodeOptionalInput(map['allowAll'], pulumi.decodeBool),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleCondition
            .fromMap,
      ),
      denyAll: pulumi.decodeOptionalInput(map['denyAll'], pulumi.decodeBool),
      enforce: pulumi.decodeOptionalInput(map['enforce'], pulumi.decodeBool),
      values: pulumi.decodeOptionalObjectInput(
        map['values'],
        PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleValues
            .fromMap,
      ),
    );
  }
}
