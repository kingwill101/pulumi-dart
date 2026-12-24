import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of allowing or disallowing IPs originating within Azure through the firewall. If the firewall is disabled, this is not enforced.
enum FirewallAllowAzureIpsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static FirewallAllowAzureIpsState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown FirewallAllowAzureIpsState value: $value',
    ),
  };
}
