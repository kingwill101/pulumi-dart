import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes if the custom rule is in enabled or disabled state. Defaults to Enabled if not specified.
enum WebApplicationFirewallState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static WebApplicationFirewallState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError(
      'Unknown WebApplicationFirewallState value: $value',
    ),
  };
}
