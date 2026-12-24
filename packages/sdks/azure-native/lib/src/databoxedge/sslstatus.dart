import 'package:pulumi/pulumi.dart' as pulumi;

/// Signifies whether SSL needs to be enabled or not.
enum SSLStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SSLStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SSLStatus value: $value'),
  };
}
