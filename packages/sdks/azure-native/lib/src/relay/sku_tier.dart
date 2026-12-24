import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of this SKU.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard");

  static SkuTier fromValue(String value) => switch (value) {
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
