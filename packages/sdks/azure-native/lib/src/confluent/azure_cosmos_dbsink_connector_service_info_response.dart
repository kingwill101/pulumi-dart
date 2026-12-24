// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when auth_type is AzureCosmosDBSinkConnector
class const AzureCosmosDBSinkConnectorServiceInfoResponse({
  /// The connector service type.
  /// Expected value is 'AzureCosmosDBSinkConnector'.
  required final pulumi.Input<String> connectorServiceType,

  /// Azure Cosmos Database Connection Endpoint
  final pulumi.Input<String?>? cosmosConnectionEndpoint,

  /// Azure Cosmos Database Containers Topic Mapping
  final pulumi.Input<String?>? cosmosContainersTopicMapping,

  /// Azure Cosmos Database Name
  final pulumi.Input<String?>? cosmosDatabaseName,

  /// Azure Cosmos Database Id Strategy
  final pulumi.Input<String?>? cosmosIdStrategy,

  /// Azure Cosmos Database Master Key
  final pulumi.Input<String?>? cosmosMasterKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorServiceType': connectorServiceType,
      'cosmosConnectionEndpoint': ?cosmosConnectionEndpoint,
      'cosmosContainersTopicMapping': ?cosmosContainersTopicMapping,
      'cosmosDatabaseName': ?cosmosDatabaseName,
      'cosmosIdStrategy': ?cosmosIdStrategy,
      'cosmosMasterKey': ?cosmosMasterKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorServiceType: pulumi.decodeInput(
        map['connectorServiceType'],
        pulumi.decodeString,
      ),
      cosmosConnectionEndpoint: pulumi.decodeOptionalInput(
        map['cosmosConnectionEndpoint'],
        pulumi.decodeString,
      ),
      cosmosContainersTopicMapping: pulumi.decodeOptionalInput(
        map['cosmosContainersTopicMapping'],
        pulumi.decodeString,
      ),
      cosmosDatabaseName: pulumi.decodeOptionalInput(
        map['cosmosDatabaseName'],
        pulumi.decodeString,
      ),
      cosmosIdStrategy: pulumi.decodeOptionalInput(
        map['cosmosIdStrategy'],
        pulumi.decodeString,
      ),
      cosmosMasterKey: pulumi.decodeOptionalInput(
        map['cosmosMasterKey'],
        pulumi.decodeString,
      ),
    );
  }
}
