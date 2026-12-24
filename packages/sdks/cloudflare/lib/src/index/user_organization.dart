// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserOrganization({
  /// Identifier
  final pulumi.Input<String?>? id,

  /// Organization name.
  final pulumi.Input<String?>? name,

  /// Access permissions for this User.
  final pulumi.Input<List<String>?>? permissions,

  /// List of roles that a user has within an organization.
  final pulumi.Input<List<String>?>? roles,

  /// Whether the user is a member of the organization or has an invitation pending.
  /// Available values: "member", "invited".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'permissions': ?permissions,
      'roles': ?roles,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
