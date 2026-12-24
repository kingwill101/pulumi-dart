// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HyperVReplicationPolicy resources.
class const HyperVReplicationPolicyState({
  /// Specifies the frequency at which to create application consistent recovery points.
  final pulumi.Input<int?>? applicationConsistentSnapshotFrequencyInHours,

  /// The name of the replication policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The duration in hours for which the recovery points need to be stored.
  final pulumi.Input<int?>? recoveryPointRetentionInHours,

  /// The id of the vault that should be updated. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? recoveryVaultId,

  /// Specifies how frequently data should be synchronized between source and target locations. Possible values are `30` and `300`.
  final pulumi.Input<int?>? replicationIntervalInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConsistentSnapshotFrequencyInHours':
          ?applicationConsistentSnapshotFrequencyInHours,
      'name': ?name,
      'recoveryPointRetentionInHours': ?recoveryPointRetentionInHours,
      'recoveryVaultId': ?recoveryVaultId,
      'replicationIntervalInSeconds': ?replicationIntervalInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConsistentSnapshotFrequencyInHours: pulumi.decodeOptionalInput(
        map['applicationConsistentSnapshotFrequencyInHours'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryPointRetentionInHours: pulumi.decodeOptionalInput(
        map['recoveryPointRetentionInHours'],
        pulumi.decodeInt,
      ),
      recoveryVaultId: pulumi.decodeOptionalInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
      replicationIntervalInSeconds: pulumi.decodeOptionalInput(
        map['replicationIntervalInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
