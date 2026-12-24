// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_role_management_policy_assignment_args_doc}
/// Arguments for getRoleManagementPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_role_management_policy_assignment_args_doc}
class const GetRoleManagementPolicyAssignmentArgs({
  /// The name of format {guid_guid} the role management policy assignment to get.
  required final pulumi.Input<String> roleManagementPolicyAssignmentName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleManagementPolicyAssignmentName': roleManagementPolicyAssignmentName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleManagementPolicyAssignmentName: pulumi.decodeInput(
        map['roleManagementPolicyAssignmentName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
