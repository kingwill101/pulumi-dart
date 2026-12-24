// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_organization_member_args_doc}
/// The set of arguments for OrganizationMember.
/// {@endtemplate}
/// {@macro pulumi_index_organization_member_args_doc}
class const OrganizationMemberArgs({
  /// The Pulumi Cloud organization name.
  required final pulumi.Input<String> organizationName,

  /// The built-in organization role. One of `member`, `admin`, `billing-manager`, `reader`, `builder`, `maintainer`. `reader`, `builder` and `maintainer` exist only in organizations that use stored default roles. In those organizations `member` means the organization's default role: the member follows it if an administrator changes it. Defaults to `member` on create. Ignored when `roleId` is set.
  final pulumi.Input<String?>? role,

  /// The ID of a custom (fine-grained) organization role to assign. Takes precedence over `role`.
  final pulumi.Input<String?>? roleId,

  /// The Pulumi Cloud username of the member.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'role': ?role,
      'roleId': ?roleId,
      'username': username,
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
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
