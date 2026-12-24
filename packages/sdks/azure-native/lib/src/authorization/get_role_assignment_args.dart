// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_role_assignment_args_doc}
/// Arguments for getRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_role_assignment_args_doc}
class const GetRoleAssignmentArgs({
  /// The name of the role assignment. It can be any valid GUID.
  required final pulumi.Input<String> roleAssignmentName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,

  /// Tenant ID for cross-tenant request
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleAssignmentName': roleAssignmentName,
      'scope': scope,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleAssignmentName: pulumi.decodeInput(
        map['roleAssignmentName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
