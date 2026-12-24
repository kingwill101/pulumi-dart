import 'package:pulumi/pulumi.dart' as pulumi;

/// Allowed replication region
enum ReplicationRegion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  westUs2("WestUs2"),
  northEurope("NorthEurope"),
  australiaEast("AustraliaEast"),
  brazilSouth("BrazilSouth"),
  southEastAsia("SouthEastAsia"),
  southAfricaNorth("SouthAfricaNorth"),
  none("None");

  static ReplicationRegion fromValue(String value) => switch (value) {
    "Default" => .default_,
    "WestUs2" => .westUs2,
    "NorthEurope" => .northEurope,
    "AustraliaEast" => .australiaEast,
    "BrazilSouth" => .brazilSouth,
    "SouthEastAsia" => .southEastAsia,
    "SouthAfricaNorth" => .southAfricaNorth,
    "None" => .none,
    _ => throw ArgumentError('Unknown ReplicationRegion value: $value'),
  };
}
