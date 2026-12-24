import 'package:pulumi/pulumi.dart' as pulumi;

/// High availability mode for a server.
enum PostgreSqlFlexibleServerHighAvailabilityMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  zoneRedundant("ZoneRedundant"),
  sameZone("SameZone");

  static PostgreSqlFlexibleServerHighAvailabilityMode fromValue(String value) =>
      switch (value) {
        "Disabled" => .disabled,
        "ZoneRedundant" => .zoneRedundant,
        "SameZone" => .sameZone,
        _ => throw ArgumentError(
          'Unknown PostgreSqlFlexibleServerHighAvailabilityMode value: $value',
        ),
      };
}
