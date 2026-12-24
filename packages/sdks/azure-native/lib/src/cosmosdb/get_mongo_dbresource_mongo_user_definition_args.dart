// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_mongo_dbresource_mongo_user_definition_args_doc}
/// Arguments for getMongoDBResourceMongoUserDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_mongo_dbresource_mongo_user_definition_args_doc}
class const GetMongoDBResourceMongoUserDefinitionArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// The ID for the User Definition {dbName.userName}.
  required final pulumi.Input<String> mongoUserDefinitionId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'mongoUserDefinitionId': mongoUserDefinitionId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      mongoUserDefinitionId: pulumi.decodeInput(
        map['mongoUserDefinitionId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
