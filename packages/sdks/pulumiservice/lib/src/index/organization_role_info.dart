// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationRoleInfo({
  /// Whether this is one of the roles every organization has (Admin, Member and Billing Manager), rather than a custom role.
  required final pulumi.Input<bool> builtIn,

  /// The role's description, if it has one.
  final pulumi.Input<String?>? description,

  /// The role's name, as shown in the Pulumi Cloud console.
  required final pulumi.Input<String> name,

  /// The role's ID. Pass it to inputs that take a role ID, such as `TeamRoleAssignment.roleId` and `OrganizationMember.roleId`.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtIn': builtIn,
      'description': ?description,
      'name': name,
      'roleId': roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtIn: pulumi.decodeInput(map['builtIn'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
