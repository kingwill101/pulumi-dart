// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_constraint_org_policy_constraint_custom_custom_constraint.dart';
import 'posture_policy_set_policy_constraint_org_policy_constraint_custom_policy_rule.dart';

class const PosturePolicySetPolicyConstraintOrgPolicyConstraintCustom({
  /// Organization policy custom constraint definition.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomCustomConstraint?
  >?
  customConstraint,

  /// Definition of policy rules
  /// Structure is documented below.
  required final pulumi.Input<
    List<PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRule>
  >
  policyRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConstraint':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomCustomConstraint,
            Map<String, dynamic>
          >(customConstraint, (value) => value.toMap()),
      'policyRules':
          pulumi.Input.mapInputValue<
            List<
              PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRule
            >,
            List<Map<String, dynamic>>
          >(
            policyRules,
            (value) =>
                pulumi.Input.encodeList<
                  PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConstraint: pulumi.decodeOptionalObjectInput(
        map['customConstraint'],
        PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomCustomConstraint
            .fromMap,
      ),
      policyRules: pulumi.decodeInput(
        map['policyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRule
              .fromMap,
        ),
      ),
    );
  }
}
