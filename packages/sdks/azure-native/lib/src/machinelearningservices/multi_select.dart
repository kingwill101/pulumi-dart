import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether it is allowed to select multiple classes in this category.
enum MultiSelect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static MultiSelect fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown MultiSelect value: $value'),
  };
}
