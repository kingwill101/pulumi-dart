import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of this Sku
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard");

  static SkuName fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
