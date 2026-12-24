import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of a managed cluster SKU. If not specified, the default is 'Free'. See [AKS Pricing Tier](https://learn.microsoft.com/azure/aks/free-standard-pricing-tiers) for more details.
enum ManagedClusterSKUTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePremium("Premium"),
  valueStandard("Standard"),
  valueFree("Free");

  static ManagedClusterSKUTier fromValue(String value) => switch (value) {
    "Premium" => .valuePremium,
    "Standard" => .valueStandard,
    "Free" => .valueFree,
    _ => throw ArgumentError('Unknown ManagedClusterSKUTier value: $value'),
  };
}
