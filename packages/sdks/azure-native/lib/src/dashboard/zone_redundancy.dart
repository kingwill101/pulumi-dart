import 'package:pulumi/pulumi.dart' as pulumi;

/// The zone redundancy setting of the Grafana instance.
enum ZoneRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ZoneRedundancy fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown ZoneRedundancy value: $value'),
  };
}
