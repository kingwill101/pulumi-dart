// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSnapshot.
class const GetSnapshotFileV1beta1Result({
  /// The time when the snapshot was created.
  final String? createTime,

  /// A description of the snapshot with 2048 characters or less. Requests with longer descriptions will be rejected.
  final String? description,

  /// The amount of bytes needed to allocate a full copy of the snapshot content
  final String? filesystemUsedBytes,

  /// Resource labels to represent user provided metadata.
  final Map<String, String>? labels,

  /// The resource name of the snapshot, in the format `projects/{project_id}/locations/{location_id}/instances/{instance_id}/snapshots/{snapshot_id}`.
  final String? name,

  /// The snapshot state.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'filesystemUsedBytes': ?filesystemUsedBytes,
      'labels': ?labels,
      'name': ?name,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filesystemUsedBytes: pulumi.decodeOptional(
        map['filesystemUsedBytes'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
