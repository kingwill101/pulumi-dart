// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_open_zfs_snapshot_filter.dart';

/// Result data returned by getOpenZfsSnapshot.
class const GetOpenZfsSnapshotResult({
  /// ARN of the snapshot.
  final String? arn,

  /// Time that the resource was created.
  final String? creationTime,
  final List<GetOpenZfsSnapshotFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? mostRecent,
  final String? name,
  final String? region,

  /// ID of the snapshot.
  final String? snapshotId,
  final List<String>? snapshotIds,

  /// List of Tag values, with a maximum of 50 elements.
  final Map<String, String>? tags,

  /// ID of the volume that the snapshot is of.
  final String? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOpenZfsSnapshotFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'region': ?region,
      'snapshotId': ?snapshotId,
      'snapshotIds': ?snapshotIds,
      'tags': ?tags,
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetOpenZfsSnapshotFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      snapshotId: pulumi.decodeOptional(map['snapshotId'], pulumi.decodeString),
      snapshotIds: pulumi.decodeOptional(
        map['snapshotIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumeId: pulumi.decodeOptional(map['volumeId'], pulumi.decodeString),
    );
  }
}
