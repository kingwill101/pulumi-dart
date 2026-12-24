import 'package:pulumi/pulumi.dart' as pulumi;

/// High availability mode for a server.
enum HighAvailabilityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueZoneRedundant("ZoneRedundant"),
  valueSameZone("SameZone");

  static HighAvailabilityMode fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "ZoneRedundant" => .valueZoneRedundant,
    "SameZone" => .valueSameZone,
    _ => throw ArgumentError('Unknown HighAvailabilityMode value: $value'),
  };
}
