// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationRole.
class const GetOrganizationRoleResult({
  /// Whether this is one of the roles every organization has (Admin, Member and Billing Manager), rather than a custom role.
  final bool? builtIn,

  /// The role's description, if it has one.
  final String? description,

  /// The role's name, as shown in the Pulumi Cloud console.
  final String? name,

  /// The role's ID. Pass it to inputs that take a role ID, such as `TeamRoleAssignment.roleId` and `OrganizationMember.roleId`.
  final String? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtIn': ?builtIn,
      'description': ?description,
      'name': ?name,
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtIn: pulumi.decodeOptional(map['builtIn'], pulumi.decodeBool),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      roleId: pulumi.decodeOptional(map['roleId'], pulumi.decodeString),
    );
  }
}
