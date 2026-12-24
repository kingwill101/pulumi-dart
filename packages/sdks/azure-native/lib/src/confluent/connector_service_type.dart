import 'package:pulumi/pulumi.dart' as pulumi;

/// The connector service type.
enum ConnectorServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureBlobStorageSinkConnector("AzureBlobStorageSinkConnector"),
  azureBlobStorageSourceConnector("AzureBlobStorageSourceConnector"),
  azureCosmosDBSinkConnector("AzureCosmosDBSinkConnector"),
  azureCosmosDBSourceConnector("AzureCosmosDBSourceConnector"),
  azureSynapseAnalyticsSinkConnector("AzureSynapseAnalyticsSinkConnector");

  static ConnectorServiceType fromValue(String value) => switch (value) {
    "AzureBlobStorageSinkConnector" => .azureBlobStorageSinkConnector,
    "AzureBlobStorageSourceConnector" => .azureBlobStorageSourceConnector,
    "AzureCosmosDBSinkConnector" => .azureCosmosDBSinkConnector,
    "AzureCosmosDBSourceConnector" => .azureCosmosDBSourceConnector,
    "AzureSynapseAnalyticsSinkConnector" => .azureSynapseAnalyticsSinkConnector,
    _ => throw ArgumentError('Unknown ConnectorServiceType value: $value'),
  };
}
