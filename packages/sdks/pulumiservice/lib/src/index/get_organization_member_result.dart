// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationMember.
class const GetOrganizationMemberResult({
  /// The member's built-in role (member, admin, billing-manager, reader, builder, maintainer). Absent when a custom role is assigned — check `roleId` in that case.
  final String? role,

  /// The custom role ID assigned to this member, if any.
  final String? roleId,

  /// The name of the currently assigned role (custom role name, or built-in role).
  final String? roleName,

  /// The member's Pulumi Cloud username.
  final String? username,

  /// Whether this member is an admin in Pulumi Cloud without admin access on the backing identity provider.
  final bool? virtualAdmin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'role': ?role,
      'roleId': ?roleId,
      'roleName': ?roleName,
      'username': ?username,
      'virtualAdmin': ?virtualAdmin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      roleId: pulumi.decodeOptional(map['roleId'], pulumi.decodeString),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
      virtualAdmin: pulumi.decodeOptional(
        map['virtualAdmin'],
        pulumi.decodeBool,
      ),
    );
  }
}
