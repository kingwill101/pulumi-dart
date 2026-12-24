// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCosmosDbDataConnection.
class const GetCosmosDbDataConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID of the Cosmos DB account used to create the data connection.
  final String? cosmosDbAccountResourceId,

  /// The name of an existing container in the Cosmos DB database.
  final String? cosmosDbContainer,

  /// The name of an existing database in the Cosmos DB account.
  final String? cosmosDbDatabase,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Kind of the endpoint for the data connection
  /// Expected value is 'CosmosDb'.
  final String? kind,

  /// Resource location.
  final String? location,

  /// The object ID of the managed identity resource.
  final String? managedIdentityObjectId,

  /// The resource ID of a managed system or user-assigned identity. The identity is used to authenticate with Cosmos DB.
  final String? managedIdentityResourceId,

  /// The name of an existing mapping rule to use when ingesting the retrieved data.
  final String? mappingRuleName,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// Optional. If defined, the data connection retrieves Cosmos DB documents created or updated after the specified retrieval start date.
  final String? retrievalStartDate,

  /// The case-sensitive name of the existing target table in your cluster. Retrieved data is ingested into this table.
  final String? tableName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cosmosDbAccountResourceId': ?cosmosDbAccountResourceId,
      'cosmosDbContainer': ?cosmosDbContainer,
      'cosmosDbDatabase': ?cosmosDbDatabase,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'managedIdentityObjectId': ?managedIdentityObjectId,
      'managedIdentityResourceId': ?managedIdentityResourceId,
      'mappingRuleName': ?mappingRuleName,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'retrievalStartDate': ?retrievalStartDate,
      'tableName': ?tableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cosmosDbAccountResourceId: pulumi.decodeOptional(
        map['cosmosDbAccountResourceId'],
        pulumi.decodeString,
      ),
      cosmosDbContainer: pulumi.decodeOptional(
        map['cosmosDbContainer'],
        pulumi.decodeString,
      ),
      cosmosDbDatabase: pulumi.decodeOptional(
        map['cosmosDbDatabase'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedIdentityObjectId: pulumi.decodeOptional(
        map['managedIdentityObjectId'],
        pulumi.decodeString,
      ),
      managedIdentityResourceId: pulumi.decodeOptional(
        map['managedIdentityResourceId'],
        pulumi.decodeString,
      ),
      mappingRuleName: pulumi.decodeOptional(
        map['mappingRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retrievalStartDate: pulumi.decodeOptional(
        map['retrievalStartDate'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
