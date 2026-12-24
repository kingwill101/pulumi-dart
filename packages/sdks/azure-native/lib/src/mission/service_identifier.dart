import 'package:pulumi/pulumi.dart' as pulumi;

/// Service ID
enum ServiceIdentifier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aKS("AKS"),
  appService("AppService"),
  azureFirewalls("AzureFirewalls"),
  containerRegistry("ContainerRegistry"),
  cosmosDB("CosmosDB"),
  dataConnectors("DataConnectors"),
  insights("Insights"),
  keyVault("KeyVault"),
  logic("Logic"),
  microsoftSql("MicrosoftSQL"),
  monitoring("Monitoring"),
  postgreSql("PostgreSQL"),
  privateDNSZones("PrivateDNSZones"),
  serviceBus("ServiceBus"),
  storage("Storage");

  static ServiceIdentifier fromValue(String value) => switch (value) {
    "AKS" => .aKS,
    "AppService" => .appService,
    "AzureFirewalls" => .azureFirewalls,
    "ContainerRegistry" => .containerRegistry,
    "CosmosDB" => .cosmosDB,
    "DataConnectors" => .dataConnectors,
    "Insights" => .insights,
    "KeyVault" => .keyVault,
    "Logic" => .logic,
    "MicrosoftSQL" => .microsoftSql,
    "Monitoring" => .monitoring,
    "PostgreSQL" => .postgreSql,
    "PrivateDNSZones" => .privateDNSZones,
    "ServiceBus" => .serviceBus,
    "Storage" => .storage,
    _ => throw ArgumentError('Unknown ServiceIdentifier value: $value'),
  };
}
