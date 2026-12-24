// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_storage_box_snapshot_storage_box_snapshot_args_doc}
/// The set of arguments for StorageBoxSnapshot.
/// {@endtemplate}
/// {@macro pulumi_index_storage_box_snapshot_storage_box_snapshot_args_doc}
class const StorageBoxSnapshotArgs({
  /// Description of the Storage Box Snapshot.
  final pulumi.Input<String?>? description,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// ID of the Storage Box.
  required final pulumi.Input<int> storageBoxId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'labels': ?labels,
      'storageBoxId': storageBoxId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageBoxId: pulumi.decodeInput(map['storageBoxId'], pulumi.decodeInt),
    );
  }
}
