import 'package:pulumi/pulumi.dart' as pulumi;

/// The BackupStorageAccessTier for the LTR backups
enum BackupStorageAccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHot("Hot"),
  valueArchive("Archive");

  static BackupStorageAccessTier fromValue(String value) => switch (value) {
    "Hot" => .valueHot,
    "Archive" => .valueArchive,
    _ => throw ArgumentError('Unknown BackupStorageAccessTier value: $value'),
  };
}
