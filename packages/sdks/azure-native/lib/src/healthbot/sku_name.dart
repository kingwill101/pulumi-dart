import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the Azure Health Bot SKU
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueF0("F0"),
  valueS1("S1"),
  valueC0("C0"),
  valuePES("PES"),
  valueC1("C1");

  static SkuName fromValue(String value) => switch (value) {
    "F0" => .valueF0,
    "S1" => .valueS1,
    "C0" => .valueC0,
    "PES" => .valuePES,
    "C1" => .valueC1,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
