// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_mongo_dbresource_mongo_role_definition_args_doc}
/// Arguments for getMongoDBResourceMongoRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_mongo_dbresource_mongo_role_definition_args_doc}
class const GetMongoDBResourceMongoRoleDefinitionArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// The ID for the Role Definition {dbName.roleName}.
  required final pulumi.Input<String> mongoRoleDefinitionId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'mongoRoleDefinitionId': mongoRoleDefinitionId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      mongoRoleDefinitionId: pulumi.decodeInput(
        map['mongoRoleDefinitionId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
