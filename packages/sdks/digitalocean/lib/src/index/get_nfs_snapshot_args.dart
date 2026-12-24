// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_nfs_snapshot_get_nfs_snapshot_args_doc}
/// Arguments for getNfsSnapshot.
/// {@endtemplate}
/// {@macro pulumi_index_get_nfs_snapshot_get_nfs_snapshot_args_doc}
class const GetNfsSnapshotArgs({
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? nameRegex,

  /// The region where the NFS snapshot is located.
  final pulumi.Input<String?>? region,
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nameRegex': ?nameRegex,
      'region': ?region,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptionalInput(
        map['nameRegex'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
