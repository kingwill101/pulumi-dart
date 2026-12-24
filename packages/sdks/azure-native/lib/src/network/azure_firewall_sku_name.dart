import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of an Azure Firewall SKU.
enum AzureFirewallSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAZFWVNet("AZFW_VNet"),
  valueAZFWHub("AZFW_Hub");

  static AzureFirewallSkuName fromValue(String value) => switch (value) {
    "AZFW_VNet" => .valueAZFWVNet,
    "AZFW_Hub" => .valueAZFWHub,
    _ => throw ArgumentError('Unknown AzureFirewallSkuName value: $value'),
  };
}
