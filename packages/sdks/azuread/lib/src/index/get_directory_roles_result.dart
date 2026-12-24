// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_directory_roles_role.dart';

/// Result data returned by getDirectoryRoles.
class const GetDirectoryRolesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The object IDs of the roles.
  final List<String>? objectIds,

  /// A list of users. Each `role` object provides the attributes documented below.
  final List<GetDirectoryRolesRole>? roles,

  /// The template IDs of the roles.
  final List<String>? templateIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'objectIds': ?objectIds,
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDirectoryRolesRole, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'templateIds': ?templateIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectIds: pulumi.decodeOptional(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) =>
            pulumi.decodeObjectList(value, GetDirectoryRolesRole.fromMap),
      ),
      templateIds: pulumi.decodeOptional(
        map['templateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
