import 'package:pulumi/pulumi.dart' as pulumi;

/// The target high availability mode requested for the cluster.
enum HighAvailabilityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  sameZone("SameZone"),
  zoneRedundantPreferred("ZoneRedundantPreferred");

  static HighAvailabilityMode fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "SameZone" => .sameZone,
    "ZoneRedundantPreferred" => .zoneRedundantPreferred,
    _ => throw ArgumentError('Unknown HighAvailabilityMode value: $value'),
  };
}
