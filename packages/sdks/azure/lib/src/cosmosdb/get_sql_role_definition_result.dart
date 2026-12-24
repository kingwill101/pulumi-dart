// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sql_role_definition_permission.dart';

/// Result data returned by getSqlRoleDefinition.
class const GetSqlRoleDefinitionResult({
  final String? accountName,

  /// A list of fully qualified scopes at or below which Role Assignments may be created using this Cosmos DB SQL Role Definition.
  final List<String>? assignableScopes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The role name of the Cosmos DB SQL Role Definition.
  final String? name,

  /// A `permissions` block as defined below.
  final List<GetSqlRoleDefinitionPermission>? permissions,
  final String? resourceGroupName,
  final String? roleDefinitionId,

  /// The type of the Cosmos DB SQL Role Definition.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'assignableScopes': ?assignableScopes,
      'id': ?id,
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSqlRoleDefinitionPermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'roleDefinitionId': ?roleDefinitionId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      assignableScopes: pulumi.decodeOptional(
        map['assignableScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSqlRoleDefinitionPermission.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
