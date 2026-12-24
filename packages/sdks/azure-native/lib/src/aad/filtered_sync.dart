import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabled or Disabled flag to turn on Group-based filtered sync
enum FilteredSync(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static FilteredSync fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown FilteredSync value: $value'),
  };
}
