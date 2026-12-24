// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission.dart';
import 'role_definition_type.dart';

/// {@template pulumi_cosmosdb_sql_resource_sql_role_definition_args_doc}
/// The set of arguments for SqlResourceSqlRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_resource_sql_role_definition_args_doc}
class const SqlResourceSqlRoleDefinitionArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// A set of fully qualified Scopes at or below which Role Assignments may be created using this Role Definition. This will allow application of this Role Definition on the entire database account or any underlying Database / Collection. Must have at least one element. Scopes higher than Database account are not enforceable as assignable Scopes. Note that resources referenced in assignable Scopes need not exist.
  final pulumi.Input<List<String>?>? assignableScopes,

  /// The set of operations allowed through this Role Definition.
  final pulumi.Input<List<Permission>?>? permissions,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The GUID for the Role Definition.
  final pulumi.Input<String?>? roleDefinitionId,

  /// A user-friendly name for the Role Definition. Must be unique for the database account.
  final pulumi.Input<String?>? roleName,

  /// Indicates whether the Role Definition was built-in or user created.
  final pulumi.Input<RoleDefinitionType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'assignableScopes': ?assignableScopes,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Permission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<Permission, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'roleDefinitionId': ?roleDefinitionId,
      'roleName': ?roleName,
      'type': ?pulumi.Input.mapOptionalInputValue<RoleDefinitionType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      assignableScopes: pulumi.decodeOptionalInput(
        map['assignableScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, Permission.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        RoleDefinitionType.fromValue,
      ),
    );
  }
}
