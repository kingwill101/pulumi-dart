// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_role_management_policy_args_doc}
/// Arguments for getRoleManagementPolicy.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_role_management_policy_args_doc}
class const GetRoleManagementPolicyArgs({
  /// The name (guid) of the role management policy to get.
  required final pulumi.Input<String> roleManagementPolicyName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleManagementPolicyName': roleManagementPolicyName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleManagementPolicyName: pulumi.decodeInput(
        map['roleManagementPolicyName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
