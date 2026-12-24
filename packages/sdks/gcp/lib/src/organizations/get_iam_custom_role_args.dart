// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_iam_custom_role_get_iam_custom_role_args_doc}
/// Arguments for getIamCustomRole.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_iam_custom_role_get_iam_custom_role_args_doc}
class const GetIamCustomRoleArgs({
  /// The numeric ID of the organization in which you want to create a custom role.
  required final pulumi.Input<String> orgId,

  /// The role id that has been used for this role.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'orgId': orgId, 'roleId': roleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
