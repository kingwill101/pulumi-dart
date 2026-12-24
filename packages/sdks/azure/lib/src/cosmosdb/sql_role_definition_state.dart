// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_role_definition_permission.dart';

/// Input properties used for looking up and filtering SqlRoleDefinition resources.
class const SqlRoleDefinitionState({
  /// The name of the Cosmos DB Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accountName,

  /// A list of fully qualified scopes at or below which Role Assignments may be created using this Cosmos DB SQL Role Definition. It will allow application of this Cosmos DB SQL Role Definition on the entire Database Account or any underlying Database/Collection. Scopes higher than Database Account are not enforceable as assignable scopes.
  ///
  /// &gt; **Note:** The resources referenced in assignable scopes need not exist.
  final pulumi.Input<List<String>?>? assignableScopes,

  /// An user-friendly name for the Cosmos DB SQL Role Definition which must be unique for the Database Account.
  final pulumi.Input<String?>? name,

  /// A `permissions` block as defined below.
  final pulumi.Input<List<SqlRoleDefinitionPermission>?>? permissions,

  /// The name of the Resource Group in which the Cosmos DB SQL Role Definition is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The GUID as the name of the Cosmos DB SQL Role Definition - one will be generated if not specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? roleDefinitionId,

  /// The type of the Cosmos DB SQL Role Definition. Possible values are `BuiltInRole` and `CustomRole`. Defaults to `CustomRole`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'assignableScopes': ?assignableScopes,
      'name': ?name,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlRoleDefinitionPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  SqlRoleDefinitionPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': ?resourceGroupName,
      'roleDefinitionId': ?roleDefinitionId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      assignableScopes: pulumi.decodeOptionalInput(
        map['assignableScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) =>
            pulumi.decodeObjectList(value, SqlRoleDefinitionPermission.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
