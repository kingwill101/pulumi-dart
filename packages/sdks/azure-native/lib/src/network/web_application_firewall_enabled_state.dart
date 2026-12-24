import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the policy.
enum WebApplicationFirewallEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static WebApplicationFirewallEnabledState fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallEnabledState value: $value',
        ),
      };
}
