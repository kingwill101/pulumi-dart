import 'package:pulumi/pulumi.dart' as pulumi;

/// The unit that 'retained_backups' represents.
enum BackupRetentionSettingsRetentionUnit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  retentionUnitUnspecified("RETENTION_UNIT_UNSPECIFIED"),
  count("COUNT");

  static BackupRetentionSettingsRetentionUnit fromValue(String value) =>
      switch (value) {
        "RETENTION_UNIT_UNSPECIFIED" => .retentionUnitUnspecified,
        "COUNT" => .count,
        _ => throw ArgumentError(
          'Unknown BackupRetentionSettingsRetentionUnit value: $value',
        ),
      };
}
