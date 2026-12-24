import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU size.
enum SkuSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExtraSmall("Extra small"),
  valueSmall("Small"),
  valueMedium("Medium"),
  valueLarge("Large");

  static SkuSize fromValue(String value) => switch (value) {
    "Extra small" => .valueExtraSmall,
    "Small" => .valueSmall,
    "Medium" => .valueMedium,
    "Large" => .valueLarge,
    _ => throw ArgumentError('Unknown SkuSize value: $value'),
  };
}
