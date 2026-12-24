import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not zone redundancy is enabled for this container registry replication
enum ZoneRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ZoneRedundancy fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ZoneRedundancy value: $value'),
  };
}
