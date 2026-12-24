import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the status of migration between backup policy types.
enum BackupPolicyMigrationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueInProgress("InProgress"),
  valueCompleted("Completed"),
  valueFailed("Failed");

  static BackupPolicyMigrationStatus fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "InProgress" => .valueInProgress,
    "Completed" => .valueCompleted,
    "Failed" => .valueFailed,
    _ => throw ArgumentError(
      'Unknown BackupPolicyMigrationStatus value: $value',
    ),
  };
}
