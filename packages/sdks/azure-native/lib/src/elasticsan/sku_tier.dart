import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku tier.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePremium("Premium");

  static SkuTier fromValue(String value) => switch (value) {
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
