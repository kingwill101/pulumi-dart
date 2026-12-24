// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStoragePoolResourceStatus({
  /// Number of disks used.
  required final pulumi.Input<String> diskCount,

  /// Timestamp of the last successful resize in RFC3339 text format.
  required final pulumi.Input<String> lastResizeTimestamp,

  /// Maximum allowed aggregate disk size in gigabytes.
  required final pulumi.Input<String> maxTotalProvisionedDiskCapacityGb,

  /// Space used by data stored in disks within the storage pool (in bytes).
  /// This will reflect the total number of bytes written to the disks in the pool,
  /// in contrast to the capacity of those disks.
  required final pulumi.Input<String> poolUsedCapacityBytes,

  /// Sum of all the disks' provisioned IOPS, minus some amount
  /// that is allowed per disk that is not counted towards pool's IOPS capacity.
  /// For more information, see https://cloud.google.com/compute/docs/disks/storage-pools.
  required final pulumi.Input<String> poolUsedIops,

  /// Sum of all the disks' provisioned throughput in MB/s.
  required final pulumi.Input<String> poolUsedThroughput,

  /// Amount of data written into the pool, before it is compacted.
  required final pulumi.Input<String> poolUserWrittenBytes,

  /// Sum of all the capacity provisioned in disks in this storage pool.
  /// A disk's provisioned capacity is the same as its total capacity.
  required final pulumi.Input<String> totalProvisionedDiskCapacityGb,

  /// Sum of all the disks' provisioned IOPS.
  required final pulumi.Input<String> totalProvisionedDiskIops,

  /// Sum of all the disks' provisioned throughput in MB/s,
  /// minus some amount that is allowed per disk that is not counted towards pool's throughput capacity.
  required final pulumi.Input<String> totalProvisionedDiskThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskCount': diskCount,
      'lastResizeTimestamp': lastResizeTimestamp,
      'maxTotalProvisionedDiskCapacityGb': maxTotalProvisionedDiskCapacityGb,
      'poolUsedCapacityBytes': poolUsedCapacityBytes,
      'poolUsedIops': poolUsedIops,
      'poolUsedThroughput': poolUsedThroughput,
      'poolUserWrittenBytes': poolUserWrittenBytes,
      'totalProvisionedDiskCapacityGb': totalProvisionedDiskCapacityGb,
      'totalProvisionedDiskIops': totalProvisionedDiskIops,
      'totalProvisionedDiskThroughput': totalProvisionedDiskThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskCount: pulumi.decodeInput(map['diskCount'], pulumi.decodeString),
      lastResizeTimestamp: pulumi.decodeInput(
        map['lastResizeTimestamp'],
        pulumi.decodeString,
      ),
      maxTotalProvisionedDiskCapacityGb: pulumi.decodeInput(
        map['maxTotalProvisionedDiskCapacityGb'],
        pulumi.decodeString,
      ),
      poolUsedCapacityBytes: pulumi.decodeInput(
        map['poolUsedCapacityBytes'],
        pulumi.decodeString,
      ),
      poolUsedIops: pulumi.decodeInput(
        map['poolUsedIops'],
        pulumi.decodeString,
      ),
      poolUsedThroughput: pulumi.decodeInput(
        map['poolUsedThroughput'],
        pulumi.decodeString,
      ),
      poolUserWrittenBytes: pulumi.decodeInput(
        map['poolUserWrittenBytes'],
        pulumi.decodeString,
      ),
      totalProvisionedDiskCapacityGb: pulumi.decodeInput(
        map['totalProvisionedDiskCapacityGb'],
        pulumi.decodeString,
      ),
      totalProvisionedDiskIops: pulumi.decodeInput(
        map['totalProvisionedDiskIops'],
        pulumi.decodeString,
      ),
      totalProvisionedDiskThroughput: pulumi.decodeInput(
        map['totalProvisionedDiskThroughput'],
        pulumi.decodeString,
      ),
    );
  }
}
