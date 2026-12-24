// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableMaintenanceConfigurationIcebergSnapshotManagementSettings({
  /// Snapshots older than this will be marked for deletion. Must be at least `1`.
  required final pulumi.Input<int> maxSnapshotAgeHours,

  /// Minimum number of snapshots to keep. Must be at least `1`.
  required final pulumi.Input<int> minSnapshotsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxSnapshotAgeHours': maxSnapshotAgeHours,
      'minSnapshotsToKeep': minSnapshotsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSnapshotAgeHours: pulumi.decodeInput(
        map['maxSnapshotAgeHours'],
        pulumi.decodeInt,
      ),
      minSnapshotsToKeep: pulumi.decodeInput(
        map['minSnapshotsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
