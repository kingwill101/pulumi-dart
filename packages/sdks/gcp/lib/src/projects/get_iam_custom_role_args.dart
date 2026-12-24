// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_get_iam_custom_role_get_iam_custom_role_args_doc}
/// Arguments for getIamCustomRole.
/// {@endtemplate}
/// {@macro pulumi_projects_get_iam_custom_role_get_iam_custom_role_args_doc}
class const GetIamCustomRoleArgs({
  /// The project were the custom role has been created in. Defaults to the provider project configuration.
  final pulumi.Input<String?>? project,

  /// The role id that has been used for this role.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'roleId': roleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
