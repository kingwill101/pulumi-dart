// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationMemberInfo({
  /// The member's built-in role (member, admin, billing-manager, reader, builder, maintainer). Absent when a custom role is assigned — check `roleId` in that case.
  final pulumi.Input<String?>? role,

  /// The custom role ID assigned to this member, if any.
  final pulumi.Input<String?>? roleId,

  /// The name of the currently assigned role (custom role name, or built-in role).
  final pulumi.Input<String?>? roleName,

  /// The member's Pulumi Cloud username.
  required final pulumi.Input<String> username,

  /// Whether this member is an admin in Pulumi Cloud without admin access on the backing identity provider.
  required final pulumi.Input<bool> virtualAdmin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'role': ?role,
      'roleId': ?roleId,
      'roleName': ?roleName,
      'username': username,
      'virtualAdmin': virtualAdmin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      virtualAdmin: pulumi.decodeInput(map['virtualAdmin'], pulumi.decodeBool),
    );
  }
}
