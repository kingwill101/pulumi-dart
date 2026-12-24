import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePremiumLRS("Premium_LRS"),
  valuePremiumZRS("Premium_ZRS");

  static SkuName fromValue(String value) => switch (value) {
    "Premium_LRS" => .valuePremiumLRS,
    "Premium_ZRS" => .valuePremiumZRS,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
