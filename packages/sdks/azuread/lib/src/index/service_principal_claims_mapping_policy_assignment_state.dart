// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServicePrincipalClaimsMappingPolicyAssignment resources.
class const ServicePrincipalClaimsMappingPolicyAssignmentState({
  /// The ID of the claims mapping policy to assign.
  final pulumi.Input<String?>? claimsMappingPolicyId,

  /// The ID of the service principal for the policy assignment.
  final pulumi.Input<String?>? servicePrincipalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimsMappingPolicyId': ?claimsMappingPolicyId,
      'servicePrincipalId': ?servicePrincipalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimsMappingPolicyId: pulumi.decodeOptionalInput(
        map['claimsMappingPolicyId'],
        pulumi.decodeString,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
    );
  }
}
