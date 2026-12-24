// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_role_restriction_evaluation_response_cloudidentity_v1beta1.dart';

/// Evaluations of restrictions applied to parent group on this membership.
class const RestrictionEvaluationsResponseCloudidentityV1beta1({
  /// Evaluation of the member restriction applied to this membership. Empty if the user lacks permission to view the restriction evaluation.
  required final pulumi.Input<
    MembershipRoleRestrictionEvaluationResponseCloudidentityV1beta1
  >
  memberRestrictionEvaluation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberRestrictionEvaluation':
          pulumi.Input.mapInputValue<
            MembershipRoleRestrictionEvaluationResponseCloudidentityV1beta1,
            Map<String, dynamic>
          >(memberRestrictionEvaluation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberRestrictionEvaluation: pulumi.decodeObjectInput(
        map['memberRestrictionEvaluation'],
        MembershipRoleRestrictionEvaluationResponseCloudidentityV1beta1.fromMap,
      ),
    );
  }
}
