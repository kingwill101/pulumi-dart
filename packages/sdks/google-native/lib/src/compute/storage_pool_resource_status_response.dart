// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Output Only] Contains output only fields.
class const StoragePoolResourceStatusResponse({
  /// Sum of all the disks' provisioned IOPS.
  required final pulumi.Input<String> aggregateDiskProvisionedIops,

  /// Sum of all the capacity provisioned in disks in this storage pool. A disk's provisioned capacity is the same as its total capacity.
  required final pulumi.Input<String> aggregateDiskSizeGb,

  /// Timestamp of the last successful resize in RFC3339 text format.
  required final pulumi.Input<String> lastResizeTimestamp,

  /// Maximum allowed aggregate disk size in gigabytes.
  required final pulumi.Input<String> maxAggregateDiskSizeGb,

  /// Number of disks used.
  required final pulumi.Input<String> numberOfDisks,

  /// Space used by data stored in disks within the storage pool (in bytes).
  required final pulumi.Input<String> usedBytes,

  /// Space used by compressed and deduped data stored in disks within the storage pool (in bytes).
  required final pulumi.Input<String> usedReducedBytes,

  /// Sum of all the disks' provisioned throughput in MB/s.
  required final pulumi.Input<String> usedThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateDiskProvisionedIops': aggregateDiskProvisionedIops,
      'aggregateDiskSizeGb': aggregateDiskSizeGb,
      'lastResizeTimestamp': lastResizeTimestamp,
      'maxAggregateDiskSizeGb': maxAggregateDiskSizeGb,
      'numberOfDisks': numberOfDisks,
      'usedBytes': usedBytes,
      'usedReducedBytes': usedReducedBytes,
      'usedThroughput': usedThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateDiskProvisionedIops: pulumi.decodeInput(
        map['aggregateDiskProvisionedIops'],
        pulumi.decodeString,
      ),
      aggregateDiskSizeGb: pulumi.decodeInput(
        map['aggregateDiskSizeGb'],
        pulumi.decodeString,
      ),
      lastResizeTimestamp: pulumi.decodeInput(
        map['lastResizeTimestamp'],
        pulumi.decodeString,
      ),
      maxAggregateDiskSizeGb: pulumi.decodeInput(
        map['maxAggregateDiskSizeGb'],
        pulumi.decodeString,
      ),
      numberOfDisks: pulumi.decodeInput(
        map['numberOfDisks'],
        pulumi.decodeString,
      ),
      usedBytes: pulumi.decodeInput(map['usedBytes'], pulumi.decodeString),
      usedReducedBytes: pulumi.decodeInput(
        map['usedReducedBytes'],
        pulumi.decodeString,
      ),
      usedThroughput: pulumi.decodeInput(
        map['usedThroughput'],
        pulumi.decodeString,
      ),
    );
  }
}
