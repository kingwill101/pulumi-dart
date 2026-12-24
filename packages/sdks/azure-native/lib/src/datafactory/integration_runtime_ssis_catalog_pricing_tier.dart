import 'package:pulumi/pulumi.dart' as pulumi;

/// The pricing tier for the catalog database. The valid values could be found in https://azure.microsoft.com/en-us/pricing/details/sql-database/
enum IntegrationRuntimeSsisCatalogPricingTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  standard("Standard"),
  premium("Premium"),
  premiumRS("PremiumRS");

  static IntegrationRuntimeSsisCatalogPricingTier fromValue(String value) =>
      switch (value) {
        "Basic" => .basic,
        "Standard" => .standard,
        "Premium" => .premium,
        "PremiumRS" => .premiumRS,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeSsisCatalogPricingTier value: $value',
        ),
      };
}
