// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserOrganization({
  /// Identifier
  required final pulumi.Input<String> id,

  /// Organization name.
  required final pulumi.Input<String> name,

  /// Access permissions for this User.
  required final pulumi.Input<List<String>> permissions,

  /// List of roles that a user has within an organization.
  required final pulumi.Input<List<String>> roles,

  /// Whether the user is a member of the organization or has an invitation pending.
  /// Available values: "member", "invited".
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'permissions': permissions,
      'roles': roles,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
