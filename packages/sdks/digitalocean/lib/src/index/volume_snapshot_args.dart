// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_volume_snapshot_volume_snapshot_args_doc}
/// The set of arguments for VolumeSnapshot.
/// {@endtemplate}
/// {@macro pulumi_index_volume_snapshot_volume_snapshot_args_doc}
class const VolumeSnapshotArgs({
  /// A name for the volume snapshot.
  final pulumi.Input<String?>? name,

  /// A list of the tags to be applied to this volume snapshot.
  final pulumi.Input<List<String>?>? tags,

  /// The ID of the volume from which the volume snapshot originated.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'tags': ?tags,
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
