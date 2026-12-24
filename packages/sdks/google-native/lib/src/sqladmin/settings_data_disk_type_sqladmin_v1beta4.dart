import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of data disk: `PD_SSD` (default) or `PD_HDD`. Not used for First Generation instances.
enum SettingsDataDiskTypeSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlDataDiskTypeUnspecified("SQL_DATA_DISK_TYPE_UNSPECIFIED"),
  pdSsd("PD_SSD"),
  pdHdd("PD_HDD"),
  obsoleteLocalSsd("OBSOLETE_LOCAL_SSD");

  static SettingsDataDiskTypeSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_DATA_DISK_TYPE_UNSPECIFIED" => .sqlDataDiskTypeUnspecified,
        "PD_SSD" => .pdSsd,
        "PD_HDD" => .pdHdd,
        "OBSOLETE_LOCAL_SSD" => .obsoleteLocalSsd,
        _ => throw ArgumentError(
          'Unknown SettingsDataDiskTypeSqladminV1beta4 value: $value',
        ),
      };
}
