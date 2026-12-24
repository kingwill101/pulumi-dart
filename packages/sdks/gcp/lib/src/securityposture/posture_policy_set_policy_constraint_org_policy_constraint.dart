// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_constraint_org_policy_constraint_policy_rule.dart';

class const PosturePolicySetPolicyConstraintOrgPolicyConstraint({
  /// Organization policy canned constraint Id
  required final pulumi.Input<String> cannedConstraintId,

  /// Definition of policy rules
  /// Structure is documented below.
  required final pulumi.Input<
    List<PosturePolicySetPolicyConstraintOrgPolicyConstraintPolicyRule>
  >
  policyRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cannedConstraintId': cannedConstraintId,
      'policyRules':
          pulumi.Input.mapInputValue<
            List<PosturePolicySetPolicyConstraintOrgPolicyConstraintPolicyRule>,
            List<Map<String, dynamic>>
          >(
            policyRules,
            (value) =>
                pulumi.Input.encodeList<
                  PosturePolicySetPolicyConstraintOrgPolicyConstraintPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cannedConstraintId: pulumi.decodeInput(
        map['cannedConstraintId'],
        pulumi.decodeString,
      ),
      policyRules: pulumi.decodeInput(
        map['policyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          PosturePolicySetPolicyConstraintOrgPolicyConstraintPolicyRule.fromMap,
        ),
      ),
    );
  }
}
