// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_compliance_standard.dart';
import 'posture_policy_set_policy_constraint.dart';

class const PosturePolicySetPolicy({
  /// Mapping for policy to security standards and controls.
  /// Structure is documented below.
  final pulumi.Input<List<PosturePolicySetPolicyComplianceStandard>?>?
  complianceStandards,

  /// Policy constraint definition.It can have the definition of one of following constraints: orgPolicyConstraint orgPolicyConstraintCustom securityHealthAnalyticsModule securityHealthAnalyticsCustomModule
  /// Structure is documented below.
  required final pulumi.Input<PosturePolicySetPolicyConstraint> constraint,

  /// Description of the policy.
  final pulumi.Input<String?>? description,

  /// ID of the policy.
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStandards':
          ?pulumi.Input.mapOptionalInputValue<
            List<PosturePolicySetPolicyComplianceStandard>,
            List<Map<String, dynamic>>
          >(
            complianceStandards,
            (value) =>
                pulumi.Input.encodeList<
                  PosturePolicySetPolicyComplianceStandard,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'constraint':
          pulumi.Input.mapInputValue<
            PosturePolicySetPolicyConstraint,
            Map<String, dynamic>
          >(constraint, (value) => value.toMap()),
      'description': ?description,
      'policyId': policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStandards: pulumi.decodeOptionalInput(
        map['complianceStandards'],
        (value) => pulumi.decodeObjectList(
          value,
          PosturePolicySetPolicyComplianceStandard.fromMap,
        ),
      ),
      constraint: pulumi.decodeObjectInput(
        map['constraint'],
        PosturePolicySetPolicyConstraint.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
