import 'package:pulumi/pulumi.dart' as pulumi;

/// Site redundancy mode
enum RedundancyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueManual("Manual"),
  valueFailover("Failover"),
  valueActiveActive("ActiveActive"),
  valueGeoRedundant("GeoRedundant");

  static RedundancyMode fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Manual" => .valueManual,
    "Failover" => .valueFailover,
    "ActiveActive" => .valueActiveActive,
    "GeoRedundant" => .valueGeoRedundant,
    _ => throw ArgumentError('Unknown RedundancyMode value: $value'),
  };
}
