// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hyper-V Replica Azure specific input for creating a protection profile.
class const HyperVReplicaAzurePolicyInput({
  /// The interval (in hours) at which Hyper-V Replica should create an application consistent snapshot within the VM.
  final pulumi.Input<int?>? applicationConsistentSnapshotFrequencyInHours,

  /// The class type.
  /// Expected value is 'HyperVReplicaAzure'.
  required final pulumi.Input<String> instanceType,

  /// The scheduled start time for the initial replication. If this parameter is Null, the initial replication starts immediately.
  final pulumi.Input<String?>? onlineReplicationStartTime,

  /// The duration (in hours) to which point the recovery history needs to be maintained.
  final pulumi.Input<int?>? recoveryPointHistoryDuration,

  /// The replication interval.
  final pulumi.Input<int?>? replicationInterval,

  /// The list of storage accounts to which the VMs in the primary cloud can replicate to.
  final pulumi.Input<List<String>?>? storageAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConsistentSnapshotFrequencyInHours':
          ?applicationConsistentSnapshotFrequencyInHours,
      'instanceType': instanceType,
      'onlineReplicationStartTime': ?onlineReplicationStartTime,
      'recoveryPointHistoryDuration': ?recoveryPointHistoryDuration,
      'replicationInterval': ?replicationInterval,
      'storageAccounts': ?storageAccounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConsistentSnapshotFrequencyInHours: pulumi.decodeOptionalInput(
        map['applicationConsistentSnapshotFrequencyInHours'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      onlineReplicationStartTime: pulumi.decodeOptionalInput(
        map['onlineReplicationStartTime'],
        pulumi.decodeString,
      ),
      recoveryPointHistoryDuration: pulumi.decodeOptionalInput(
        map['recoveryPointHistoryDuration'],
        pulumi.decodeInt,
      ),
      replicationInterval: pulumi.decodeOptionalInput(
        map['replicationInterval'],
        pulumi.decodeInt,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
