import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of this SKU.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard");

  static SkuName fromValue(String value) => switch (value) {
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
