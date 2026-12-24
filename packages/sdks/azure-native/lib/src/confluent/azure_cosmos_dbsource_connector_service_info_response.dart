// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when auth_type is AzureCosmosDBSourceConnector
class const AzureCosmosDBSourceConnectorServiceInfoResponse({
  /// The connector service type.
  /// Expected value is 'AzureCosmosDBSourceConnector'.
  required final pulumi.Input<String> connectorServiceType,

  /// Azure Cosmos Database Connection Endpoint
  final pulumi.Input<String?>? cosmosConnectionEndpoint,

  /// Azure Cosmos Database Containers Topic Mapping
  final pulumi.Input<String?>? cosmosContainersTopicMapping,

  /// Azure Cosmos Database Name
  final pulumi.Input<String?>? cosmosDatabaseName,

  /// Azure Cosmos Database Master Key
  final pulumi.Input<String?>? cosmosMasterKey,

  /// Azure Cosmos Database Message Key Enabled
  final pulumi.Input<bool?>? cosmosMessageKeyEnabled,

  /// Azure Cosmos Database Message Key Field
  final pulumi.Input<String?>? cosmosMessageKeyField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorServiceType': connectorServiceType,
      'cosmosConnectionEndpoint': ?cosmosConnectionEndpoint,
      'cosmosContainersTopicMapping': ?cosmosContainersTopicMapping,
      'cosmosDatabaseName': ?cosmosDatabaseName,
      'cosmosMasterKey': ?cosmosMasterKey,
      'cosmosMessageKeyEnabled': ?cosmosMessageKeyEnabled,
      'cosmosMessageKeyField': ?cosmosMessageKeyField,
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
      cosmosMasterKey: pulumi.decodeOptionalInput(
        map['cosmosMasterKey'],
        pulumi.decodeString,
      ),
      cosmosMessageKeyEnabled: pulumi.decodeOptionalInput(
        map['cosmosMessageKeyEnabled'],
        pulumi.decodeBool,
      ),
      cosmosMessageKeyField: pulumi.decodeOptionalInput(
        map['cosmosMessageKeyField'],
        pulumi.decodeString,
      ),
    );
  }
}
