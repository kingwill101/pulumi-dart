import 'package:pulumi/pulumi.dart' as pulumi;

/// Namespace SKU name.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  free("Free"),
  basic("Basic"),
  standard("Standard");

  static SkuName fromValue(String value) => switch (value) {
    "Free" => .free,
    "Basic" => .basic,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
