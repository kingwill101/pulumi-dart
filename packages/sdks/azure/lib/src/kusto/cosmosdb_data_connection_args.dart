// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_cosmosdb_data_connection_cosmosdb_data_connection_args_doc}
/// The set of arguments for CosmosdbDataConnection.
/// {@endtemplate}
/// {@macro pulumi_kusto_cosmosdb_data_connection_cosmosdb_data_connection_args_doc}
class const CosmosdbDataConnectionArgs({
  /// The name of an existing container in the Cosmos DB database. Changing this forces a new Kusto Cosmos DB Connection to be created.
  required final pulumi.Input<String> cosmosdbContainerId,

  /// The name of the database in the Kusto cluster. Changing this forces a new Kusto Cosmos DB Connection to be created.
  required final pulumi.Input<String> kustoDatabaseId,

  /// The Azure Region where the Data Explorer should exist. Changing this forces a new Kusto Cosmos DB Connection to be created.
  final pulumi.Input<String?>? location,

  /// The resource ID of a managed system or user-assigned identity. The identity is used to authenticate with Cosmos DB. Changing this forces a new Kusto Cosmos DB Connection to be created.
  required final pulumi.Input<String> managedIdentityId,

  /// The name of an existing mapping rule to use when ingesting the retrieved data. Changing this forces a new Kusto Cosmos DB Connection to be created.
  final pulumi.Input<String?>? mappingRuleName,

  /// The name of the data connection. Changing this forces a new Kusto Cosmos DB Connection to be created.
  final pulumi.Input<String?>? name,

  /// If defined, the data connection retrieves Cosmos DB documents created or updated after the specified retrieval start date. Changing this forces a new Kusto Cosmos DB Connection to be created.
  final pulumi.Input<String?>? retrievalStartDate,

  /// The case-sensitive name of the existing target table in your cluster. Retrieved data is ingested into this table. Changing this forces a new Kusto Cosmos DB Connection to be created.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosdbContainerId': cosmosdbContainerId,
      'kustoDatabaseId': kustoDatabaseId,
      'location': ?location,
      'managedIdentityId': managedIdentityId,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'retrievalStartDate': ?retrievalStartDate,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosdbContainerId: pulumi.decodeInput(
        map['cosmosdbContainerId'],
        pulumi.decodeString,
      ),
      kustoDatabaseId: pulumi.decodeInput(
        map['kustoDatabaseId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedIdentityId: pulumi.decodeInput(
        map['managedIdentityId'],
        pulumi.decodeString,
      ),
      mappingRuleName: pulumi.decodeOptionalInput(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retrievalStartDate: pulumi.decodeOptionalInput(
        map['retrievalStartDate'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
