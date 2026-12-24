import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static SkuName fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
