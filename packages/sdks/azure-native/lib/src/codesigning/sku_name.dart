import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the SKU.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  premium("Premium");

  static SkuName fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Premium" => .premium,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
