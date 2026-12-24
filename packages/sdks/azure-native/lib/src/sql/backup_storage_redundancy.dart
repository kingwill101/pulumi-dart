import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage account type to be used to store backups for this instance. The options are Local (LocallyRedundantStorage), Zone (ZoneRedundantStorage), Geo (GeoRedundantStorage) and GeoZone(GeoZoneRedundantStorage)
enum BackupStorageRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeo("Geo"),
  valueLocal("Local"),
  valueZone("Zone"),
  valueGeoZone("GeoZone");

  static BackupStorageRedundancy fromValue(String value) => switch (value) {
    "Geo" => .valueGeo,
    "Local" => .valueLocal,
    "Zone" => .valueZone,
    "GeoZone" => .valueGeoZone,
    _ => throw ArgumentError('Unknown BackupStorageRedundancy value: $value'),
  };
}
