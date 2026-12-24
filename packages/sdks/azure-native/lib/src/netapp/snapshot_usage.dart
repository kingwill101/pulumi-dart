import 'package:pulumi/pulumi.dart' as pulumi;

/// Manual backup using an already existing snapshot. This will always be CreateNewSnapshot for scheduled backups and UseExistingSnapshot/CreateNewSnapshot for manual backups
enum SnapshotUsage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  useExistingSnapshot("UseExistingSnapshot"),
  createNewSnapshot("CreateNewSnapshot");

  static SnapshotUsage fromValue(String value) => switch (value) {
    "UseExistingSnapshot" => .useExistingSnapshot,
    "CreateNewSnapshot" => .createNewSnapshot,
    _ => throw ArgumentError('Unknown SnapshotUsage value: $value'),
  };
}
