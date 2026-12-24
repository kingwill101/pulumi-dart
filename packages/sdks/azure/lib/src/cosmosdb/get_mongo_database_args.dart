// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_mongo_database_get_mongo_database_args_doc}
/// Arguments for getMongoDatabase.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_mongo_database_get_mongo_database_args_doc}
class const GetMongoDatabaseArgs({
  /// The name of the Cosmos DB Account where the Mongo Database exists.
  required final pulumi.Input<String> accountName,

  /// The name of this Cosmos DB Mongo Database.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Cosmos DB Mongo Database exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
