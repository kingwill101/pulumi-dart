// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volume_filter.dart';

/// Result data returned by getVolume.
class const GetVolumeResult({
  /// Volume ARN (e.g., arn:aws:ec2:us-east-1:123456789012:volume/vol-59fcb34e).
  final String? arn,

  /// Availability zone where the EBS volume exists.
  final String? availabilityZone,

  /// Timestamp when volume creation was initiated.
  final String? createTime,

  /// Whether the disk is encrypted.
  final bool? encrypted,
  final List<GetVolumeFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Amount of IOPS for the disk.
  final int? iops,

  /// ARN for the KMS encryption key.
  final String? kmsKeyId,
  final bool? mostRecent,

  /// (Optional) Specifies whether Amazon EBS Multi-Attach is enabled.
  final bool? multiAttachEnabled,

  /// ARN of the Outpost.
  final String? outpostArn,
  final String? region,

  /// Size of the drive in GiBs.
  final int? size,

  /// Snapshot_id the EBS volume is based off.
  final String? snapshotId,

  /// Map of tags for the resource.
  final Map<String, String>? tags,

  /// Throughput that the volume supports, in MiB/s.
  final int? throughput,

  /// Volume ID (e.g., vol-59fcb34e).
  final String? volumeId,

  /// EBS provisioned rate for volume initialization, in MiB/s, at which to download the snapshot blocks from Amazon S3 to the volume.
  final int? volumeInitializationRate,

  /// Type of EBS volume.
  final String? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'createTime': ?createTime,
      'encrypted': ?encrypted,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVolumeFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'mostRecent': ?mostRecent,
      'multiAttachEnabled': ?multiAttachEnabled,
      'outpostArn': ?outpostArn,
      'region': ?region,
      'size': ?size,
      'snapshotId': ?snapshotId,
      'tags': ?tags,
      'throughput': ?throughput,
      'volumeId': ?volumeId,
      'volumeInitializationRate': ?volumeInitializationRate,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVolumeFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iops: pulumi.decodeOptional(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      multiAttachEnabled: pulumi.decodeOptional(
        map['multiAttachEnabled'],
        pulumi.decodeBool,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      snapshotId: pulumi.decodeOptional(map['snapshotId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughput: pulumi.decodeOptional(map['throughput'], pulumi.decodeInt),
      volumeId: pulumi.decodeOptional(map['volumeId'], pulumi.decodeString),
      volumeInitializationRate: pulumi.decodeOptional(
        map['volumeInitializationRate'],
        pulumi.decodeInt,
      ),
      volumeType: pulumi.decodeOptional(map['volumeType'], pulumi.decodeString),
    );
  }
}
