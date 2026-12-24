import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU for the tenant.
enum CIAMResourceSKUName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valuePremiumP1("PremiumP1"),
  valuePremiumP2("PremiumP2");

  static CIAMResourceSKUName fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "PremiumP1" => .valuePremiumP1,
    "PremiumP2" => .valuePremiumP2,
    _ => throw ArgumentError('Unknown CIAMResourceSKUName value: $value'),
  };
}
