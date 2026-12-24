// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_role_info.dart';

/// Result data returned by getOrganizationRoles.
class const GetOrganizationRolesResult({
  /// The organization's roles, built-in and custom, sorted by name.
  final List<OrganizationRoleInfo>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<OrganizationRoleInfo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, OrganizationRoleInfo.fromMap),
      ),
    );
  }
}
