import 'package:pulumi/pulumi.dart' as pulumi;

/// The level of compute power that each node in the Big Data pool has.
enum NodeSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSmall("Small"),
  valueMedium("Medium"),
  valueLarge("Large"),
  valueXLarge("XLarge"),
  valueXXLarge("XXLarge"),
  valueXXXLarge("XXXLarge");

  static NodeSize fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Small" => .valueSmall,
    "Medium" => .valueMedium,
    "Large" => .valueLarge,
    "XLarge" => .valueXLarge,
    "XXLarge" => .valueXXLarge,
    "XXXLarge" => .valueXXXLarge,
    _ => throw ArgumentError('Unknown NodeSize value: $value'),
  };
}
