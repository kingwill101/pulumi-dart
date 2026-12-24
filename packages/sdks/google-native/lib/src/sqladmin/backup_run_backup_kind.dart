import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the kind of backup, PHYSICAL or DEFAULT_SNAPSHOT.
enum BackupRunBackupKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlBackupKindUnspecified("SQL_BACKUP_KIND_UNSPECIFIED"),
  snapshot("SNAPSHOT"),
  physical("PHYSICAL");

  static BackupRunBackupKind fromValue(String value) => switch (value) {
    "SQL_BACKUP_KIND_UNSPECIFIED" => .sqlBackupKindUnspecified,
    "SNAPSHOT" => .snapshot,
    "PHYSICAL" => .physical,
    _ => throw ArgumentError('Unknown BackupRunBackupKind value: $value'),
  };
}
