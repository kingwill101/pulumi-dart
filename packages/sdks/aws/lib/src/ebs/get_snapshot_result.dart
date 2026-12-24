// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_filter.dart';

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  /// ARN of the EBS Snapshot.
  final String? arn,

  /// The data encryption key identifier for the snapshot.
  final String? dataEncryptionKeyId,

  /// Description for the snapshot
  final String? description,

  /// Whether the snapshot is encrypted.
  final bool? encrypted,
  final List<GetSnapshotFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN for the KMS encryption key.
  final String? kmsKeyId,
  final bool? mostRecent,

  /// ARN of the Outpost on which the snapshot is stored.
  final String? outpostArn,

  /// Value from an Amazon-maintained list (`amazon`, `aws-marketplace`, `microsoft`) of snapshot owners.
  final String? ownerAlias,

  /// AWS account ID of the EBS snapshot owner.
  final String? ownerId,
  final List<String>? owners,
  final String? region,
  final List<String>? restorableByUserIds,

  /// Snapshot ID (e.g., snap-59fcb34e).
  final String? snapshotId,
  final List<String>? snapshotIds,

  /// Time stamp when the snapshot was initiated.
  final String? startTime,

  /// Snapshot state.
  final String? state,

  /// Storage tier in which the snapshot is stored.
  final String? storageTier,

  /// Map of tags for the resource.
  final Map<String, String>? tags,

  /// Volume ID (e.g., vol-59fcb34e).
  final String? volumeId,

  /// Size of the drive in GiBs.
  final int? volumeSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dataEncryptionKeyId': ?dataEncryptionKeyId,
      'description': ?description,
      'encrypted': ?encrypted,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSnapshotFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'mostRecent': ?mostRecent,
      'outpostArn': ?outpostArn,
      'ownerAlias': ?ownerAlias,
      'ownerId': ?ownerId,
      'owners': ?owners,
      'region': ?region,
      'restorableByUserIds': ?restorableByUserIds,
      'snapshotId': ?snapshotId,
      'snapshotIds': ?snapshotIds,
      'startTime': ?startTime,
      'state': ?state,
      'storageTier': ?storageTier,
      'tags': ?tags,
      'volumeId': ?volumeId,
      'volumeSize': ?volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dataEncryptionKeyId: pulumi.decodeOptional(
        map['dataEncryptionKeyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSnapshotFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      ownerAlias: pulumi.decodeOptional(map['ownerAlias'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      restorableByUserIds: pulumi.decodeOptional(
        map['restorableByUserIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotId: pulumi.decodeOptional(map['snapshotId'], pulumi.decodeString),
      snapshotIds: pulumi.decodeOptional(
        map['snapshotIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageTier: pulumi.decodeOptional(
        map['storageTier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumeId: pulumi.decodeOptional(map['volumeId'], pulumi.decodeString),
      volumeSize: pulumi.decodeOptional(map['volumeSize'], pulumi.decodeInt),
    );
  }
}
