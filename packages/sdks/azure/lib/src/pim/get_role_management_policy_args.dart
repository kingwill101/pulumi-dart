// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pim_get_role_management_policy_get_role_management_policy_args_doc}
/// Arguments for getRoleManagementPolicy.
/// {@endtemplate}
/// {@macro pulumi_pim_get_role_management_policy_get_role_management_policy_args_doc}
class const GetRoleManagementPolicyArgs({
  /// The scoped Role Definition ID of the role for which this policy applies.
  required final pulumi.Input<String> roleDefinitionId,

  /// The scope to which this Role Management Policy applies. Can refer to a management group, a subscription, a resource group or a resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleDefinitionId': roleDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
