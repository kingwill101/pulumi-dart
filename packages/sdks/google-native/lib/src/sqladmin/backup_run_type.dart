import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this run; can be either "AUTOMATED" or "ON_DEMAND" or "FINAL". This field defaults to "ON_DEMAND" and is ignored, when specified for insert requests.
enum BackupRunType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlBackupRunTypeUnspecified("SQL_BACKUP_RUN_TYPE_UNSPECIFIED"),
  automated("AUTOMATED"),
  onDemand("ON_DEMAND");

  static BackupRunType fromValue(String value) => switch (value) {
    "SQL_BACKUP_RUN_TYPE_UNSPECIFIED" => .sqlBackupRunTypeUnspecified,
    "AUTOMATED" => .automated,
    "ON_DEMAND" => .onDemand,
    _ => throw ArgumentError('Unknown BackupRunType value: $value'),
  };
}
