import 'package:pulumi/pulumi.dart' as pulumi;

/// Size of terminal font.
enum FontSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSmall("Small"),
  valueMedium("Medium"),
  valueLarge("Large");

  static FontSize fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Small" => .valueSmall,
    "Medium" => .valueMedium,
    "Large" => .valueLarge,
    _ => throw ArgumentError('Unknown FontSize value: $value'),
  };
}
