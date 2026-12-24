import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or set the SKU.
enum SkuDefinition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueFree("Free"),
  valueP10Premium("P10Premium"),
  valueP20Premium("P20Premium");

  static SkuDefinition fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Free" => .valueFree,
    "P10Premium" => .valueP10Premium,
    "P20Premium" => .valueP20Premium,
    _ => throw ArgumentError('Unknown SkuDefinition value: $value'),
  };
}
