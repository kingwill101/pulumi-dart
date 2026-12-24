import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe whether this data type connection is enabled or not.
enum DataTypeState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DataTypeState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DataTypeState value: $value'),
  };
}
