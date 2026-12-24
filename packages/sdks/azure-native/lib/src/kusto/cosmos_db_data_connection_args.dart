// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_cosmos_db_data_connection_args_doc}
/// The set of arguments for CosmosDbDataConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_cosmos_db_data_connection_args_doc}
class const CosmosDbDataConnectionArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The resource ID of the Cosmos DB account used to create the data connection.
  required final pulumi.Input<String> cosmosDbAccountResourceId,

  /// The name of an existing container in the Cosmos DB database.
  required final pulumi.Input<String> cosmosDbContainer,

  /// The name of an existing database in the Cosmos DB account.
  required final pulumi.Input<String> cosmosDbDatabase,

  /// The name of the data connection.
  final pulumi.Input<String?>? dataConnectionName,

  /// The name of the database in the Kusto cluster.
  required final pulumi.Input<String> databaseName,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'CosmosDb'.
  required final pulumi.Input<String> kind,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The resource ID of a managed system or user-assigned identity. The identity is used to authenticate with Cosmos DB.
  required final pulumi.Input<String> managedIdentityResourceId,

  /// The name of an existing mapping rule to use when ingesting the retrieved data.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Optional. If defined, the data connection retrieves Cosmos DB documents created or updated after the specified retrieval start date.
  final pulumi.Input<String?>? retrievalStartDate,

  /// The case-sensitive name of the existing target table in your cluster. Retrieved data is ingested into this table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'cosmosDbAccountResourceId': cosmosDbAccountResourceId,
      'cosmosDbContainer': cosmosDbContainer,
      'cosmosDbDatabase': cosmosDbDatabase,
      'dataConnectionName': ?dataConnectionName,
      'databaseName': databaseName,
      'kind': kind,
      'location': ?location,
      'managedIdentityResourceId': managedIdentityResourceId,
      'mappingRuleName': ?mappingRuleName,
      'resourceGroupName': resourceGroupName,
      'retrievalStartDate': ?retrievalStartDate,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      cosmosDbAccountResourceId: pulumi.decodeInput(
        map['cosmosDbAccountResourceId'],
        pulumi.decodeString,
      ),
      cosmosDbContainer: pulumi.decodeInput(
        map['cosmosDbContainer'],
        pulumi.decodeString,
      ),
      cosmosDbDatabase: pulumi.decodeInput(
        map['cosmosDbDatabase'],
        pulumi.decodeString,
      ),
      dataConnectionName: pulumi.decodeOptionalInput(
        map['dataConnectionName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedIdentityResourceId: pulumi.decodeInput(
        map['managedIdentityResourceId'],
        pulumi.decodeString,
      ),
      mappingRuleName: pulumi.decodeOptionalInput(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retrievalStartDate: pulumi.decodeOptionalInput(
        map['retrievalStartDate'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
