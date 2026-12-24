import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of this SKU.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueS1("S1"),
  valueS2("S2"),
  valueP1("P1"),
  valueL1("L1");

  static SkuName fromValue(String value) => switch (value) {
    "S1" => .valueS1,
    "S2" => .valueS2,
    "P1" => .valueP1,
    "L1" => .valueL1,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
