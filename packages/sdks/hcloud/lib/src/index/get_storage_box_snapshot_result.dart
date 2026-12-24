// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_snapshot_stats.dart';

/// Result data returned by getStorageBoxSnapshot.
class const GetStorageBoxSnapshotResult({
  /// Description of the Storage Box Snapshot.
  final String? description,

  /// ID of the Storage Box Snapshot.
  final int? id,

  /// Whether the Storage Box Snapshot was created automatically.
  final bool? isAutomatic,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Storage Box Snapshot.
  final String? name,

  /// Statistics of the Storage Box Snapshot.
  final GetStorageBoxSnapshotStats? stats,

  /// ID of the Storage Box.
  final int? storageBoxId,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'isAutomatic': ?isAutomatic,
      'labels': ?labels,
      'name': ?name,
      'stats': ?stats?.toMap(),
      'storageBoxId': ?storageBoxId,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      isAutomatic: pulumi.decodeOptional(map['isAutomatic'], pulumi.decodeBool),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      stats: pulumi.decodeNullableObject(
        map['stats'],
        GetStorageBoxSnapshotStats.fromMap,
      ),
      storageBoxId: pulumi.decodeOptional(
        map['storageBoxId'],
        pulumi.decodeInt,
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
