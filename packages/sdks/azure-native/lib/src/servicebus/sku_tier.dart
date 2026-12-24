import 'package:pulumi/pulumi.dart' as pulumi;

/// The billing tier of this particular SKU.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium");

  static SkuTier fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
