import 'package:pulumi/pulumi.dart' as pulumi;

/// The scale type.
enum SkuScaleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  manual("Manual"),
  automatic("Automatic");

  static SkuScaleType fromValue(String value) => switch (value) {
    "None" => .none,
    "Manual" => .manual,
    "Automatic" => .automatic,
    _ => throw ArgumentError('Unknown SkuScaleType value: $value'),
  };
}
