import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of the IP address firewall for this Data Lake Store account.
enum FirewallState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static FirewallState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown FirewallState value: $value'),
  };
}
