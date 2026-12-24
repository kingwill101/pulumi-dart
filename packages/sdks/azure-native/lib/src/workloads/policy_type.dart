import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of backup policy type
enum PolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueFull("Full"),
  valueDifferential("Differential"),
  valueLog("Log"),
  valueCopyOnlyFull("CopyOnlyFull"),
  valueIncremental("Incremental"),
  valueSnapshotFull("SnapshotFull"),
  valueSnapshotCopyOnlyFull("SnapshotCopyOnlyFull");

  static PolicyType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Full" => .valueFull,
    "Differential" => .valueDifferential,
    "Log" => .valueLog,
    "CopyOnlyFull" => .valueCopyOnlyFull,
    "Incremental" => .valueIncremental,
    "SnapshotFull" => .valueSnapshotFull,
    "SnapshotCopyOnlyFull" => .valueSnapshotCopyOnlyFull,
    _ => throw ArgumentError('Unknown PolicyType value: $value'),
  };
}
