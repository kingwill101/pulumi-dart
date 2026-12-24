import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of an Azure Firewall.
enum AzureFirewallSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valuePremium("Premium"),
  valueBasic("Basic");

  static AzureFirewallSkuTier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "Basic" => .valueBasic,
    _ => throw ArgumentError('Unknown AzureFirewallSkuTier value: $value'),
  };
}
