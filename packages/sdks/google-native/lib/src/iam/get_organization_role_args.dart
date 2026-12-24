// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_v1_get_organization_role_args_doc}
/// Arguments for getOrganizationRole.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_get_organization_role_args_doc}
class const GetOrganizationRoleArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'roleId': roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
