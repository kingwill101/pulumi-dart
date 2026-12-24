import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure data catalog SKU.
enum SkuType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFree("Free"),
  valueStandard("Standard");

  static SkuType fromValue(String value) => switch (value) {
    "Free" => .valueFree,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SkuType value: $value'),
  };
}
