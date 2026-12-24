import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable zone redundancy for all databases in this tier.
enum ZoneRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ZoneRedundancy fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ZoneRedundancy value: $value'),
  };
}
