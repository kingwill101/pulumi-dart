import 'package:pulumi/pulumi.dart' as pulumi;

/// Device Update Sku
enum SKU(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFree("Free"),
  valueStandard("Standard");

  static SKU fromValue(String value) => switch (value) {
    "Free" => .valueFree,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SKU value: $value'),
  };
}
