// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_droplet_snapshot_droplet_snapshot_args_doc}
/// The set of arguments for DropletSnapshot.
/// {@endtemplate}
/// {@macro pulumi_index_droplet_snapshot_droplet_snapshot_args_doc}
class const DropletSnapshotArgs({
  /// The ID of the Droplet from which the snapshot will be taken.
  required final pulumi.Input<String> dropletId,

  /// A name for the Droplet snapshot.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dropletId': dropletId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeInput(map['dropletId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
