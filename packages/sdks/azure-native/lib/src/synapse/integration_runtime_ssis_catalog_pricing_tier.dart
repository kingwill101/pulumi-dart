import 'package:pulumi/pulumi.dart' as pulumi;

/// The pricing tier for the catalog database. The valid values could be found in https://azure.microsoft.com/en-us/pricing/details/sql-database/
enum IntegrationRuntimeSsisCatalogPricingTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium"),
  valuePremiumRS("PremiumRS");

  static IntegrationRuntimeSsisCatalogPricingTier fromValue(String value) =>
      switch (value) {
        "Basic" => .valueBasic,
        "Standard" => .valueStandard,
        "Premium" => .valuePremium,
        "PremiumRS" => .valuePremiumRS,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeSsisCatalogPricingTier value: $value',
        ),
      };
}
