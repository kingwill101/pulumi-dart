// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticsan_get_volume_snapshot_args_doc}
/// Arguments for getVolumeSnapshot.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_get_volume_snapshot_args_doc}
class const GetVolumeSnapshotArgs({
  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the volume snapshot within the given volume group.
  required final pulumi.Input<String> snapshotName,

  /// The name of the VolumeGroup.
  required final pulumi.Input<String> volumeGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanName': elasticSanName,
      'resourceGroupName': resourceGroupName,
      'snapshotName': snapshotName,
      'volumeGroupName': volumeGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      snapshotName: pulumi.decodeInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
      volumeGroupName: pulumi.decodeInput(
        map['volumeGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
