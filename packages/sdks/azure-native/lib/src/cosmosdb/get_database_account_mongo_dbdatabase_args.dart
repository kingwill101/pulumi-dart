// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_database_account_mongo_dbdatabase_args_doc}
/// Arguments for getDatabaseAccountMongoDBDatabase.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_database_account_mongo_dbdatabase_args_doc}
class const GetDatabaseAccountMongoDBDatabaseArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB database name.
  required final pulumi.Input<String> databaseName,

  /// Name of an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
