import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the Azure Storage Redundancy. Example: Locally Redundant Storage.
enum AzureStorageRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  locallyRedundant("LocallyRedundant"),
  zoneRedundant("ZoneRedundant"),
  geoRedundant("GeoRedundant"),
  readAccessGeoRedundant("ReadAccessGeoRedundant");

  static AzureStorageRedundancy fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "LocallyRedundant" => .locallyRedundant,
    "ZoneRedundant" => .zoneRedundant,
    "GeoRedundant" => .geoRedundant,
    "ReadAccessGeoRedundant" => .readAccessGeoRedundant,
    _ => throw ArgumentError('Unknown AzureStorageRedundancy value: $value'),
  };
}
