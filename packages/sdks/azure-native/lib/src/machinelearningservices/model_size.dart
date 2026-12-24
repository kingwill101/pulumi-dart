import 'package:pulumi/pulumi.dart' as pulumi;

/// Image model size.
enum ModelSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  small("Small"),
  medium("Medium"),
  large("Large"),
  extraLarge("ExtraLarge");

  static ModelSize fromValue(String value) => switch (value) {
    "None" => .none,
    "Small" => .small,
    "Medium" => .medium,
    "Large" => .large,
    "ExtraLarge" => .extraLarge,
    _ => throw ArgumentError('Unknown ModelSize value: $value'),
  };
}
