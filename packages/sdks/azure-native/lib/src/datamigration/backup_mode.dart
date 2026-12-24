import 'package:pulumi/pulumi.dart' as pulumi;

/// Backup Mode to specify whether to use existing backup or create new backup.
enum BackupMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreateBackup("CreateBackup"),
  valueExistingBackup("ExistingBackup");

  static BackupMode fromValue(String value) => switch (value) {
    "CreateBackup" => .valueCreateBackup,
    "ExistingBackup" => .valueExistingBackup,
    _ => throw ArgumentError('Unknown BackupMode value: $value'),
  };
}
