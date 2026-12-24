import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type.
enum StorageSettingTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeoRedundant("GeoRedundant"),
  valueLocallyRedundant("LocallyRedundant"),
  valueZoneRedundant("ZoneRedundant");

  static StorageSettingTypes fromValue(String value) => switch (value) {
    "GeoRedundant" => .valueGeoRedundant,
    "LocallyRedundant" => .valueLocallyRedundant,
    "ZoneRedundant" => .valueZoneRedundant,
    _ => throw ArgumentError('Unknown StorageSettingTypes value: $value'),
  };
}
