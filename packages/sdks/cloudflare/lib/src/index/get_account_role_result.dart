// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_role_permissions.dart';

/// Result data returned by getAccountRole.
class const GetAccountRoleResult({
  /// Account identifier tag.
  final String? accountId,

  /// Description of role's permissions.
  final String? description,

  /// Role identifier tag.
  final String? id,

  /// Role name.
  final String? name,
  final GetAccountRolePermissions? permissions,

  /// Role identifier tag.
  final String? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'permissions': ?permissions?.toMap(),
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeNullableObject(
        map['permissions'],
        GetAccountRolePermissions.fromMap,
      ),
      roleId: pulumi.decodeOptional(map['roleId'], pulumi.decodeString),
    );
  }
}
