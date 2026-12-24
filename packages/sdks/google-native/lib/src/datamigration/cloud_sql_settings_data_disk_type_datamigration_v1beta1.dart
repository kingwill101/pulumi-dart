import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of storage: `PD_SSD` (default) or `PD_HDD`.
enum CloudSqlSettingsDataDiskTypeDatamigrationV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sqlDataDiskTypeUnspecified("SQL_DATA_DISK_TYPE_UNSPECIFIED"),
  pdSsd("PD_SSD"),
  pdHdd("PD_HDD");

  static CloudSqlSettingsDataDiskTypeDatamigrationV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "SQL_DATA_DISK_TYPE_UNSPECIFIED" => .sqlDataDiskTypeUnspecified,
    "PD_SSD" => .pdSsd,
    "PD_HDD" => .pdHdd,
    _ => throw ArgumentError(
      'Unknown CloudSqlSettingsDataDiskTypeDatamigrationV1beta1 value: $value',
    ),
  };
}
