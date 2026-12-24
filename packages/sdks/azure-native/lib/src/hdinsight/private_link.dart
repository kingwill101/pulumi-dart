import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether or not private link is enabled.
enum PrivateLink(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static PrivateLink fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown PrivateLink value: $value'),
  };
}
