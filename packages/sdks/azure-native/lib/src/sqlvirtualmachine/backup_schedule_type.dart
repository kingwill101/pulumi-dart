import 'package:pulumi/pulumi.dart' as pulumi;

/// Backup schedule type.
enum BackupScheduleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manual("Manual"),
  automated("Automated");

  static BackupScheduleType fromValue(String value) => switch (value) {
    "Manual" => .manual,
    "Automated" => .automated,
    _ => throw ArgumentError('Unknown BackupScheduleType value: $value'),
  };
}
