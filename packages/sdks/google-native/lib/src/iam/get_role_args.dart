// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_v1_get_role_args_doc}
/// Arguments for getRole.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_get_role_args_doc}
class const GetRoleArgs({
  final pulumi.Input<String?>? project,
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
