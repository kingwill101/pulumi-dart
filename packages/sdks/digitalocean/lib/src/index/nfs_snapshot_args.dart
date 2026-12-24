// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_nfs_snapshot_nfs_snapshot_args_doc}
/// The set of arguments for NfsSnapshot.
/// {@endtemplate}
/// {@macro pulumi_index_nfs_snapshot_nfs_snapshot_args_doc}
class const NfsSnapshotArgs({
  /// A name for the NFS snapshot. Must be lowercase and composed only of numbers, letters, and "-", up to a limit of 64 characters.
  final pulumi.Input<String?>? name,

  /// The region where the NFS snapshot will be created.
  required final pulumi.Input<String> region,

  /// The ID of the NFS share to snapshot.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': region,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
