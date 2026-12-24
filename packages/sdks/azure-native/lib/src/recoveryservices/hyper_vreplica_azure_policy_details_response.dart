// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hyper-V Replica Azure specific protection profile details.
class const HyperVReplicaAzurePolicyDetailsResponse({
  /// The active storage account Id.
  final pulumi.Input<String?>? activeStorageAccountId,

  /// The interval (in hours) at which Hyper-V Replica should create an application consistent snapshot within the VM.
  final pulumi.Input<int?>? applicationConsistentSnapshotFrequencyInHours,

  /// A value indicating whether encryption is enabled for virtual machines in this cloud.
  final pulumi.Input<String?>? encryption,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'HyperVReplicaAzure'.
  required final pulumi.Input<String> instanceType,

  /// The scheduled start time for the initial replication. If this parameter is Null, the initial replication starts immediately.
  final pulumi.Input<String?>? onlineReplicationStartTime,

  /// The duration (in hours) to which point the recovery history needs to be maintained.
  final pulumi.Input<int?>? recoveryPointHistoryDurationInHours,

  /// The replication interval.
  final pulumi.Input<int?>? replicationInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeStorageAccountId': ?activeStorageAccountId,
      'applicationConsistentSnapshotFrequencyInHours':
          ?applicationConsistentSnapshotFrequencyInHours,
      'encryption': ?encryption,
      'instanceType': instanceType,
      'onlineReplicationStartTime': ?onlineReplicationStartTime,
      'recoveryPointHistoryDurationInHours':
          ?recoveryPointHistoryDurationInHours,
      'replicationInterval': ?replicationInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeStorageAccountId: pulumi.decodeOptionalInput(
        map['activeStorageAccountId'],
        pulumi.decodeString,
      ),
      applicationConsistentSnapshotFrequencyInHours: pulumi.decodeOptionalInput(
        map['applicationConsistentSnapshotFrequencyInHours'],
        pulumi.decodeInt,
      ),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      onlineReplicationStartTime: pulumi.decodeOptionalInput(
        map['onlineReplicationStartTime'],
        pulumi.decodeString,
      ),
      recoveryPointHistoryDurationInHours: pulumi.decodeOptionalInput(
        map['recoveryPointHistoryDurationInHours'],
        pulumi.decodeInt,
      ),
      replicationInterval: pulumi.decodeOptionalInput(
        map['replicationInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
