// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_app_cosmos_dbassociation_spring_cloud_app_cosmos_dbassociation_args_doc}
/// The set of arguments for SpringCloudAppCosmosDBAssociation.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_app_cosmos_dbassociation_spring_cloud_app_cosmos_dbassociation_args_doc}
class const SpringCloudAppCosmosDBAssociationArgs({
  /// Specifies the API type which should be used when connecting to the CosmosDB Account. Possible values are `cassandra`, `gremlin`, `mongo`, `sql` or `table`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiType,

  /// Specifies the CosmosDB Account access key.
  required final pulumi.Input<String> cosmosdbAccessKey,

  /// Specifies the ID of the CosmosDB Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cosmosdbAccountId,

  /// Specifies the name of the Cassandra Keyspace which the Spring Cloud App should be associated with. Should only be set when `apiType` is `cassandra`.
  final pulumi.Input<String?>? cosmosdbCassandraKeyspaceName,

  /// Specifies the name of the Gremlin Database which the Spring Cloud App should be associated with. Should only be set when `apiType` is `gremlin`.
  final pulumi.Input<String?>? cosmosdbGremlinDatabaseName,

  /// Specifies the name of the Gremlin Graph which the Spring Cloud App should be associated with. Should only be set when `apiType` is `gremlin`.
  final pulumi.Input<String?>? cosmosdbGremlinGraphName,

  /// Specifies the name of the Mongo Database which the Spring Cloud App should be associated with. Should only be set when `apiType` is `mongo`.
  final pulumi.Input<String?>? cosmosdbMongoDatabaseName,

  /// Specifies the name of the SQL Database which the Spring Cloud App should be associated with. Should only be set when `apiType` is `sql`.
  final pulumi.Input<String?>? cosmosdbSqlDatabaseName,

  /// Specifies the name of the Spring Cloud Application Association. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Spring Cloud Application where this Association is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiType': apiType,
      'cosmosdbAccessKey': cosmosdbAccessKey,
      'cosmosdbAccountId': cosmosdbAccountId,
      'cosmosdbCassandraKeyspaceName': ?cosmosdbCassandraKeyspaceName,
      'cosmosdbGremlinDatabaseName': ?cosmosdbGremlinDatabaseName,
      'cosmosdbGremlinGraphName': ?cosmosdbGremlinGraphName,
      'cosmosdbMongoDatabaseName': ?cosmosdbMongoDatabaseName,
      'cosmosdbSqlDatabaseName': ?cosmosdbSqlDatabaseName,
      'name': ?name,
      'springCloudAppId': springCloudAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiType: pulumi.decodeInput(map['apiType'], pulumi.decodeString),
      cosmosdbAccessKey: pulumi.decodeInput(
        map['cosmosdbAccessKey'],
        pulumi.decodeString,
      ),
      cosmosdbAccountId: pulumi.decodeInput(
        map['cosmosdbAccountId'],
        pulumi.decodeString,
      ),
      cosmosdbCassandraKeyspaceName: pulumi.decodeOptionalInput(
        map['cosmosdbCassandraKeyspaceName'],
        pulumi.decodeString,
      ),
      cosmosdbGremlinDatabaseName: pulumi.decodeOptionalInput(
        map['cosmosdbGremlinDatabaseName'],
        pulumi.decodeString,
      ),
      cosmosdbGremlinGraphName: pulumi.decodeOptionalInput(
        map['cosmosdbGremlinGraphName'],
        pulumi.decodeString,
      ),
      cosmosdbMongoDatabaseName: pulumi.decodeOptionalInput(
        map['cosmosdbMongoDatabaseName'],
        pulumi.decodeString,
      ),
      cosmosdbSqlDatabaseName: pulumi.decodeOptionalInput(
        map['cosmosdbSqlDatabaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
