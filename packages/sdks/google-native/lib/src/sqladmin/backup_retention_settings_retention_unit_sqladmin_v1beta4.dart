import 'package:pulumi/pulumi.dart' as pulumi;

/// The unit that 'retained_backups' represents.
enum BackupRetentionSettingsRetentionUnitSqladminV1beta4(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  retentionUnitUnspecified("RETENTION_UNIT_UNSPECIFIED"),
  count("COUNT");

  static BackupRetentionSettingsRetentionUnitSqladminV1beta4 fromValue(
    String value,
  ) => switch (value) {
    "RETENTION_UNIT_UNSPECIFIED" => .retentionUnitUnspecified,
    "COUNT" => .count,
    _ => throw ArgumentError(
      'Unknown BackupRetentionSettingsRetentionUnitSqladminV1beta4 value: $value',
    ),
  };
}
