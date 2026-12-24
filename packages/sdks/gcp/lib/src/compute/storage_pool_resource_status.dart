// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StoragePoolResourceStatus({
  /// (Output)
  /// Number of disks used.
  final pulumi.Input<String?>? diskCount,

  /// (Output)
  /// Timestamp of the last successful resize in RFC3339 text format.
  final pulumi.Input<String?>? lastResizeTimestamp,

  /// (Output)
  /// Maximum allowed aggregate disk size in gigabytes.
  final pulumi.Input<String?>? maxTotalProvisionedDiskCapacityGb,

  /// (Output)
  /// Space used by data stored in disks within the storage pool (in bytes).
  /// This will reflect the total number of bytes written to the disks in the pool, in contrast to the capacity of those disks.
  final pulumi.Input<String?>? poolUsedCapacityBytes,

  /// (Output)
  /// Sum of all the disks' provisioned IOPS, minus some amount that is allowed per disk that is not counted towards pool's IOPS capacity. For more information, see https://cloud.google.com/compute/docs/disks/storage-pools.
  final pulumi.Input<String?>? poolUsedIops,

  /// (Output)
  /// Sum of all the disks' provisioned throughput in MB/s.
  final pulumi.Input<String?>? poolUsedThroughput,

  /// (Output)
  /// Amount of data written into the pool, before it is compacted.
  final pulumi.Input<String?>? poolUserWrittenBytes,

  /// (Output)
  /// Sum of all the capacity provisioned in disks in this storage pool.
  /// A disk's provisioned capacity is the same as its total capacity.
  final pulumi.Input<String?>? totalProvisionedDiskCapacityGb,

  /// (Output)
  /// Sum of all the disks' provisioned IOPS.
  final pulumi.Input<String?>? totalProvisionedDiskIops,

  /// (Output)
  /// Sum of all the disks' provisioned throughput in MB/s,
  /// minus some amount that is allowed per disk that is not counted towards pool's throughput capacity.
  final pulumi.Input<String?>? totalProvisionedDiskThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskCount': ?diskCount,
      'lastResizeTimestamp': ?lastResizeTimestamp,
      'maxTotalProvisionedDiskCapacityGb': ?maxTotalProvisionedDiskCapacityGb,
      'poolUsedCapacityBytes': ?poolUsedCapacityBytes,
      'poolUsedIops': ?poolUsedIops,
      'poolUsedThroughput': ?poolUsedThroughput,
      'poolUserWrittenBytes': ?poolUserWrittenBytes,
      'totalProvisionedDiskCapacityGb': ?totalProvisionedDiskCapacityGb,
      'totalProvisionedDiskIops': ?totalProvisionedDiskIops,
      'totalProvisionedDiskThroughput': ?totalProvisionedDiskThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskCount: pulumi.decodeOptionalInput(
        map['diskCount'],
        pulumi.decodeString,
      ),
      lastResizeTimestamp: pulumi.decodeOptionalInput(
        map['lastResizeTimestamp'],
        pulumi.decodeString,
      ),
      maxTotalProvisionedDiskCapacityGb: pulumi.decodeOptionalInput(
        map['maxTotalProvisionedDiskCapacityGb'],
        pulumi.decodeString,
      ),
      poolUsedCapacityBytes: pulumi.decodeOptionalInput(
        map['poolUsedCapacityBytes'],
        pulumi.decodeString,
      ),
      poolUsedIops: pulumi.decodeOptionalInput(
        map['poolUsedIops'],
        pulumi.decodeString,
      ),
      poolUsedThroughput: pulumi.decodeOptionalInput(
        map['poolUsedThroughput'],
        pulumi.decodeString,
      ),
      poolUserWrittenBytes: pulumi.decodeOptionalInput(
        map['poolUserWrittenBytes'],
        pulumi.decodeString,
      ),
      totalProvisionedDiskCapacityGb: pulumi.decodeOptionalInput(
        map['totalProvisionedDiskCapacityGb'],
        pulumi.decodeString,
      ),
      totalProvisionedDiskIops: pulumi.decodeOptionalInput(
        map['totalProvisionedDiskIops'],
        pulumi.decodeString,
      ),
      totalProvisionedDiskThroughput: pulumi.decodeOptionalInput(
        map['totalProvisionedDiskThroughput'],
        pulumi.decodeString,
      ),
    );
  }
}
