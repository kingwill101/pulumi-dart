// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_service_principal_claims_mapping_policy_assignment_service_principal_claims_mapping_policy_assignment_args_doc}
/// The set of arguments for ServicePrincipalClaimsMappingPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_index_service_principal_claims_mapping_policy_assignment_service_principal_claims_mapping_policy_assignment_args_doc}
class const ServicePrincipalClaimsMappingPolicyAssignmentArgs({
  /// The ID of the claims mapping policy to assign.
  required final pulumi.Input<String> claimsMappingPolicyId,

  /// The ID of the service principal for the policy assignment.
  required final pulumi.Input<String> servicePrincipalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimsMappingPolicyId': claimsMappingPolicyId,
      'servicePrincipalId': servicePrincipalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimsMappingPolicyId: pulumi.decodeInput(
        map['claimsMappingPolicyId'],
        pulumi.decodeString,
      ),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
    );
  }
}
