import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of this run.
enum BackupRunStatusSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlBackupRunStatusUnspecified("SQL_BACKUP_RUN_STATUS_UNSPECIFIED"),
  enqueued("ENQUEUED"),
  overdue("OVERDUE"),
  running("RUNNING"),
  failed("FAILED"),
  successful("SUCCESSFUL"),
  skipped("SKIPPED"),
  deletionPending("DELETION_PENDING"),
  deletionFailed("DELETION_FAILED"),
  deleted("DELETED");

  static BackupRunStatusSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_BACKUP_RUN_STATUS_UNSPECIFIED" => .sqlBackupRunStatusUnspecified,
        "ENQUEUED" => .enqueued,
        "OVERDUE" => .overdue,
        "RUNNING" => .running,
        "FAILED" => .failed,
        "SUCCESSFUL" => .successful,
        "SKIPPED" => .skipped,
        "DELETION_PENDING" => .deletionPending,
        "DELETION_FAILED" => .deletionFailed,
        "DELETED" => .deleted,
        _ => throw ArgumentError(
          'Unknown BackupRunStatusSqladminV1beta4 value: $value',
        ),
      };
}
