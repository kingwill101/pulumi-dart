// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_role_definition_type.dart';
import 'privilege.dart';
import 'role.dart';

/// {@template pulumi_cosmosdb_mongo_dbresource_mongo_role_definition_args_doc}
/// The set of arguments for MongoDBResourceMongoRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_mongo_dbresource_mongo_role_definition_args_doc}
class const MongoDBResourceMongoRoleDefinitionArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// The database name for which access is being granted for this Role Definition.
  final pulumi.Input<String?>? databaseName,

  /// The ID for the Role Definition {dbName.roleName}.
  final pulumi.Input<String?>? mongoRoleDefinitionId,

  /// A set of privileges contained by the Role Definition. This will allow application of this Role Definition on the entire database account or any underlying Database / Collection. Scopes higher than Database are not enforceable as privilege.
  final pulumi.Input<List<Privilege>?>? privileges,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// A user-friendly name for the Role Definition. Must be unique for the database account.
  final pulumi.Input<String?>? roleName,

  /// The set of roles inherited by this Role Definition.
  final pulumi.Input<List<Role>?>? roles,

  /// Indicates whether the Role Definition was built-in or user created.
  final pulumi.Input<MongoRoleDefinitionType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'databaseName': ?databaseName,
      'mongoRoleDefinitionId': ?mongoRoleDefinitionId,
      'privileges':
          ?pulumi.Input.mapOptionalInputValue<
            List<Privilege>,
            List<Map<String, dynamic>>
          >(
            privileges,
            (value) => pulumi.Input.encodeList<Privilege, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceGroupName': resourceGroupName,
      'roleName': ?roleName,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<Role>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) => pulumi.Input.encodeList<Role, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'type':
          ?pulumi.Input.mapOptionalInputValue<MongoRoleDefinitionType, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      mongoRoleDefinitionId: pulumi.decodeOptionalInput(
        map['mongoRoleDefinitionId'],
        pulumi.decodeString,
      ),
      privileges: pulumi.decodeOptionalInput(
        map['privileges'],
        (value) => pulumi.decodeObjectList(value, Privilege.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, Role.fromMap),
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        MongoRoleDefinitionType.fromValue,
      ),
    );
  }
}
