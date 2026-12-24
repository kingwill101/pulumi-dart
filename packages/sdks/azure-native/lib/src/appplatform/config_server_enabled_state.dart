import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabled state of the config server. This is only used in Consumption tier.
enum ConfigServerEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ConfigServerEnabledState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ConfigServerEnabledState value: $value'),
  };
}
