import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of this SKU.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium");

  static SkuName fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
