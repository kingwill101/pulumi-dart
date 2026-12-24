import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueF0("F0"),
  valueS1("S1");

  static SkuName fromValue(String value) => switch (value) {
    "F0" => .valueF0,
    "S1" => .valueS1,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
