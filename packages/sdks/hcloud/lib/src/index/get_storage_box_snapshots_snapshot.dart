// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_snapshots_snapshot_stats.dart';

class const GetStorageBoxSnapshotsSnapshot({
  /// Description of the Storage Box Snapshot.
  required final pulumi.Input<String> description,

  /// ID of the Storage Box Snapshot.
  required final pulumi.Input<int> id,

  /// Whether the Storage Box Snapshot was created automatically.
  required final pulumi.Input<bool> isAutomatic,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Storage Box Snapshot.
  required final pulumi.Input<String> name,

  /// Statistics of the Storage Box Snapshot.
  required final pulumi.Input<GetStorageBoxSnapshotsSnapshotStats> stats,

  /// ID of the Storage Box.
  required final pulumi.Input<int> storageBoxId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'id': id,
      'isAutomatic': isAutomatic,
      'labels': labels,
      'name': name,
      'stats':
          pulumi.Input.mapInputValue<
            GetStorageBoxSnapshotsSnapshotStats,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
      'storageBoxId': storageBoxId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isAutomatic: pulumi.decodeInput(map['isAutomatic'], pulumi.decodeBool),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      stats: pulumi.decodeObjectInput(
        map['stats'],
        GetStorageBoxSnapshotsSnapshotStats.fromMap,
      ),
      storageBoxId: pulumi.decodeInput(map['storageBoxId'], pulumi.decodeInt),
    );
  }
}
