import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage redundancy setting of a vault
enum StandardTierStorageRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueLocallyRedundant("LocallyRedundant"),
  valueGeoRedundant("GeoRedundant"),
  valueZoneRedundant("ZoneRedundant");

  static StandardTierStorageRedundancy fromValue(String value) =>
      switch (value) {
        "Invalid" => .valueInvalid,
        "LocallyRedundant" => .valueLocallyRedundant,
        "GeoRedundant" => .valueGeoRedundant,
        "ZoneRedundant" => .valueZoneRedundant,
        _ => throw ArgumentError(
          'Unknown StandardTierStorageRedundancy value: $value',
        ),
      };
}
