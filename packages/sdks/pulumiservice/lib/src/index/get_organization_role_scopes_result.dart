// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_scope_info.dart';

/// Result data returned by getOrganizationRoleScopes.
class const GetOrganizationRoleScopesResult({
  final List<RoleScopeInfo>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scopes': ?switch (scopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RoleScopeInfo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeObjectList(value, RoleScopeInfo.fromMap),
      ),
    );
  }
}
