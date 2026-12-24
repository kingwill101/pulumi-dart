import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets Azure Pricing Tier - Free, Basic, etc.
enum AzurePricingTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  basic("Basic");

  static AzurePricingTier fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown AzurePricingTier value: $value'),
  };
}
