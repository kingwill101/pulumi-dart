// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_creation_data.dart';

/// {@template pulumi_elasticsan_volume_snapshot_args_doc}
/// The set of arguments for VolumeSnapshot.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_volume_snapshot_args_doc}
class const VolumeSnapshotArgs({
  /// Data used when creating a volume snapshot.
  required final pulumi.Input<SnapshotCreationData> creationData,

  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the volume snapshot within the given volume group.
  final pulumi.Input<String?>? snapshotName,

  /// The name of the VolumeGroup.
  required final pulumi.Input<String> volumeGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationData':
          pulumi.Input.mapInputValue<
            SnapshotCreationData,
            Map<String, dynamic>
          >(creationData, (value) => value.toMap()),
      'elasticSanName': elasticSanName,
      'resourceGroupName': resourceGroupName,
      'snapshotName': ?snapshotName,
      'volumeGroupName': volumeGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationData: pulumi.decodeObjectInput(
        map['creationData'],
        SnapshotCreationData.fromMap,
      ),
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      snapshotName: pulumi.decodeOptionalInput(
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
