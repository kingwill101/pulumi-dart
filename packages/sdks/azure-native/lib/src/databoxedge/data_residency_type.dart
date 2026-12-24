import 'package:pulumi/pulumi.dart' as pulumi;

/// DataResidencyType enum
enum DataResidencyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeoZoneReplication("GeoZoneReplication"),
  valueZoneReplication("ZoneReplication");

  static DataResidencyType fromValue(String value) => switch (value) {
    "GeoZoneReplication" => .valueGeoZoneReplication,
    "ZoneReplication" => .valueZoneReplication,
    _ => throw ArgumentError('Unknown DataResidencyType value: $value'),
  };
}
