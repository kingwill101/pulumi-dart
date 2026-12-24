// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role.dart';

/// {@template pulumi_cosmosdb_mongo_dbresource_mongo_user_definition_args_doc}
/// The set of arguments for MongoDBResourceMongoUserDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_mongo_dbresource_mongo_user_definition_args_doc}
class const MongoDBResourceMongoUserDefinitionArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// A custom definition for the USer Definition.
  final pulumi.Input<String?>? customData,

  /// The database name for which access is being granted for this User Definition.
  final pulumi.Input<String?>? databaseName,

  /// The Mongo Auth mechanism. For now, we only support auth mechanism SCRAM-SHA-256.
  final pulumi.Input<String?>? mechanisms,

  /// The ID for the User Definition {dbName.userName}.
  final pulumi.Input<String?>? mongoUserDefinitionId,

  /// The password for User Definition. Response does not contain user password.
  final pulumi.Input<String?>? password,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The set of roles inherited by the User Definition.
  final pulumi.Input<List<Role>?>? roles,

  /// The user name for User Definition.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'customData': ?customData,
      'databaseName': ?databaseName,
      'mechanisms': ?mechanisms,
      'mongoUserDefinitionId': ?mongoUserDefinitionId,
      'password': ?password,
      'resourceGroupName': resourceGroupName,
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
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      mechanisms: pulumi.decodeOptionalInput(
        map['mechanisms'],
        pulumi.decodeString,
      ),
      mongoUserDefinitionId: pulumi.decodeOptionalInput(
        map['mongoUserDefinitionId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, Role.fromMap),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
