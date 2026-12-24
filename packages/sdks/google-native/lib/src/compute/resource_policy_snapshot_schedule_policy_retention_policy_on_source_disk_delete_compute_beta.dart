import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the behavior to apply to scheduled snapshots when the source disk is deleted.
enum ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDeleteComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  applyRetentionPolicy("APPLY_RETENTION_POLICY"),
  keepAutoSnapshots("KEEP_AUTO_SNAPSHOTS"),
  unspecifiedOnSourceDiskDelete("UNSPECIFIED_ON_SOURCE_DISK_DELETE");

  static ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDeleteComputeBeta
  fromValue(String value) => switch (value) {
    "APPLY_RETENTION_POLICY" => .applyRetentionPolicy,
    "KEEP_AUTO_SNAPSHOTS" => .keepAutoSnapshots,
    "UNSPECIFIED_ON_SOURCE_DISK_DELETE" => .unspecifiedOnSourceDiskDelete,
    _ => throw ArgumentError(
      'Unknown ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDeleteComputeBeta value: $value',
    ),
  };
}
