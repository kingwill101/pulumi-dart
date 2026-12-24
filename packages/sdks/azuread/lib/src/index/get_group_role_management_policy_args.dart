// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_group_role_management_policy_get_group_role_management_policy_args_doc}
/// Arguments for getGroupRoleManagementPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_group_role_management_policy_get_group_role_management_policy_args_doc}
class const GetGroupRoleManagementPolicyArgs({
  /// The ID of the Azure AD group for which the policy applies.
  required final pulumi.Input<String> groupId,

  /// The type of assignment this policy covers. Can be either `member` or `owner`.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId, 'roleId': roleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
