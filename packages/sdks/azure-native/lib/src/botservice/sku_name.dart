import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  f0("F0"),
  s1("S1");

  static SkuName fromValue(String value) => switch (value) {
    "F0" => .f0,
    "S1" => .s1,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
