import 'package:pulumi/pulumi.dart' as pulumi;

/// Namespace SKU name.
enum ZoneRedundancyPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static ZoneRedundancyPreference fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown ZoneRedundancyPreference value: $value'),
  };
}
