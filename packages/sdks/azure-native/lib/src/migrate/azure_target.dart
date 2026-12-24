import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Target
enum AzureTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  sqlDatabase("SqlDatabase"),
  sqlMI("SqlMI"),
  flexServerPG("FlexServerPG"),
  oracleIaasVM("OracleIaasVM"),
  azureSpringApps("AzureSpringApps"),
  sAPAzureInstance("SAPAzureInstance"),
  aKS("AKS"),
  mySQLAzureFlexServer("MySQLAzureFlexServer"),
  azureSQLVM("AzureSQLVM"),
  azureVM("AzureVM"),
  azureAppService("AzureAppService"),
  azureAppServiceContainer("AzureAppServiceContainer"),
  avs("Avs");

  static AzureTarget fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "SqlDatabase" => .sqlDatabase,
    "SqlMI" => .sqlMI,
    "FlexServerPG" => .flexServerPG,
    "OracleIaasVM" => .oracleIaasVM,
    "AzureSpringApps" => .azureSpringApps,
    "SAPAzureInstance" => .sAPAzureInstance,
    "AKS" => .aKS,
    "MySQLAzureFlexServer" => .mySQLAzureFlexServer,
    "AzureSQLVM" => .azureSQLVM,
    "AzureVM" => .azureVM,
    "AzureAppService" => .azureAppService,
    "AzureAppServiceContainer" => .azureAppServiceContainer,
    "Avs" => .avs,
    _ => throw ArgumentError('Unknown AzureTarget value: $value'),
  };
}
