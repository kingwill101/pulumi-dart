// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_storage_box_snapshot_get_storage_box_snapshot_args_doc}
/// Arguments for getStorageBoxSnapshot.
/// {@endtemplate}
/// {@macro pulumi_index_get_storage_box_snapshot_get_storage_box_snapshot_args_doc}
class const GetStorageBoxSnapshotArgs({
  /// ID of the Storage Box Snapshot.
  final pulumi.Input<int?>? id,

  /// Name of the Storage Box Snapshot.
  final pulumi.Input<String?>? name,

  /// ID of the Storage Box.
  required final pulumi.Input<int> storageBoxId,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'storageBoxId': storageBoxId,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageBoxId: pulumi.decodeInput(map['storageBoxId'], pulumi.decodeInt),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
