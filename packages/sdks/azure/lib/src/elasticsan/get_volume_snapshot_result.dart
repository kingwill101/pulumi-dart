// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVolumeSnapshot.
class const GetVolumeSnapshotResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The resource ID from which the Snapshot is created.
  final String? sourceId,

  /// The size of source volume.
  final int? sourceVolumeSizeInGib,
  final String? volumeGroupId,

  /// The source volume name of the Snapshot.
  final String? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'sourceId': ?sourceId,
      'sourceVolumeSizeInGib': ?sourceVolumeSizeInGib,
      'volumeGroupId': ?volumeGroupId,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sourceId: pulumi.decodeOptional(map['sourceId'], pulumi.decodeString),
      sourceVolumeSizeInGib: pulumi.decodeOptional(
        map['sourceVolumeSizeInGib'],
        pulumi.decodeInt,
      ),
      volumeGroupId: pulumi.decodeOptional(
        map['volumeGroupId'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeOptional(map['volumeName'], pulumi.decodeString),
    );
  }
}
