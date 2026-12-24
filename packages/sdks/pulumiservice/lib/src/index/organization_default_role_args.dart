// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_organization_default_role_args_doc}
/// The set of arguments for OrganizationDefaultRole.
/// {@endtemplate}
/// {@macro pulumi_index_organization_default_role_args_doc}
class const OrganizationDefaultRoleArgs({
  /// The Pulumi Cloud organization name.
  required final pulumi.Input<String> organizationName,

  /// The built-in role to use as the default. One of `reader`, `builder` or `maintainer`. Exactly one of `role` and `roleId` must be set.
  final pulumi.Input<String?>? role,

  /// The ID of a custom role to use as the default. Exactly one of `role` and `roleId` must be set.
  final pulumi.Input<String?>? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'role': ?role,
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
    );
  }
}
