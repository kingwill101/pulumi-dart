// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_dbdatabase_resource.dart';

/// {@template pulumi_cosmosdb_database_account_mongo_dbdatabase_args_doc}
/// The set of arguments for DatabaseAccountMongoDBDatabase.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_database_account_mongo_dbdatabase_args_doc}
class const DatabaseAccountMongoDBDatabaseArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB database name.
  final pulumi.Input<String?>? databaseName,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  required final pulumi.Input<Map<String, String>> options,

  /// The standard JSON format of a MongoDB database
  required final pulumi.Input<MongoDBDatabaseResource> resource,

  /// Name of an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'databaseName': ?databaseName,
      'options': options,
      'resource':
          pulumi.Input.mapInputValue<
            MongoDBDatabaseResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        MongoDBDatabaseResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
