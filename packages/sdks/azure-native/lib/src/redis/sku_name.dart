import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Redis cache to deploy. Valid values: (Basic, Standard, Premium)
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  standard("Standard"),
  premium("Premium");

  static SkuName fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Standard" => .standard,
    "Premium" => .premium,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
