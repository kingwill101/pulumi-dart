// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticsan_get_volume_snapshot_get_volume_snapshot_args_doc}
/// Arguments for getVolumeSnapshot.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_get_volume_snapshot_get_volume_snapshot_args_doc}
class const GetVolumeSnapshotArgs({
  /// The name of the Elastic SAN Volume Snapshot.
  required final pulumi.Input<String> name,

  /// The Elastic SAN Volume Group ID within which the Elastic SAN Volume Snapshot exists.
  required final pulumi.Input<String> volumeGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'volumeGroupId': volumeGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      volumeGroupId: pulumi.decodeInput(
        map['volumeGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
