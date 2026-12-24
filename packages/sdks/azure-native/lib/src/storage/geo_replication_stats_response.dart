// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Statistics related to replication for storage account's Blob, Table, Queue and File services. It is only available when geo-redundant replication is enabled for the storage account.
class const GeoReplicationStatsResponse({
  /// A boolean flag which indicates whether or not account failover is supported for the account.
  required final pulumi.Input<bool> canFailover,

  /// A boolean flag which indicates whether or not planned account failover is supported for the account.
  required final pulumi.Input<bool> canPlannedFailover,

  /// All primary writes preceding this UTC date/time value are guaranteed to be available for read operations. Primary writes following this point in time may or may not be available for reads. Element may be default value if value of LastSyncTime is not available, this can happen if secondary is offline or we are in bootstrap.
  required final pulumi.Input<String> lastSyncTime,

  /// The redundancy type of the account after an account failover is performed.
  required final pulumi.Input<String> postFailoverRedundancy,

  /// The redundancy type of the account after a planned account failover is performed.
  required final pulumi.Input<String> postPlannedFailoverRedundancy,

  /// The status of the secondary location. Possible values are: - Live: Indicates that the secondary location is active and operational. - Bootstrap: Indicates initial synchronization from the primary location to the secondary location is in progress.This typically occurs when replication is first enabled. - Unavailable: Indicates that the secondary location is temporarily unavailable.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canFailover': canFailover,
      'canPlannedFailover': canPlannedFailover,
      'lastSyncTime': lastSyncTime,
      'postFailoverRedundancy': postFailoverRedundancy,
      'postPlannedFailoverRedundancy': postPlannedFailoverRedundancy,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canFailover: pulumi.decodeInput(map['canFailover'], pulumi.decodeBool),
      canPlannedFailover: pulumi.decodeInput(
        map['canPlannedFailover'],
        pulumi.decodeBool,
      ),
      lastSyncTime: pulumi.decodeInput(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      postFailoverRedundancy: pulumi.decodeInput(
        map['postFailoverRedundancy'],
        pulumi.decodeString,
      ),
      postPlannedFailoverRedundancy: pulumi.decodeInput(
        map['postPlannedFailoverRedundancy'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
