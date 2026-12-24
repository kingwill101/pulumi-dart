// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_role_management_policy_assignment_args_doc}
/// The set of arguments for RoleManagementPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_role_management_policy_assignment_args_doc}
class const RoleManagementPolicyAssignmentArgs({
  /// The policy id role management policy assignment.
  final pulumi.Input<String?>? policyId,

  /// The role definition of management policy assignment.
  final pulumi.Input<String?>? roleDefinitionId,

  /// The name of format {guid_guid} the role management policy assignment to get.
  final pulumi.Input<String?>? roleManagementPolicyAssignmentName,

  /// The role management policy scope.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': ?policyId,
      'roleDefinitionId': ?roleDefinitionId,
      'roleManagementPolicyAssignmentName': ?roleManagementPolicyAssignmentName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      roleManagementPolicyAssignmentName: pulumi.decodeOptionalInput(
        map['roleManagementPolicyAssignmentName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
