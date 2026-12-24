import 'package:pulumi/pulumi.dart' as pulumi;

/// A value indicating whether trusted platform module to be enabled.
enum SecurityConfiguration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static SecurityConfiguration fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown SecurityConfiguration value: $value'),
  };
}
