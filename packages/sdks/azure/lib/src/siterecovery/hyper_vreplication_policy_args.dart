// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_hyper_vreplication_policy_hyper_vreplication_policy_args_doc}
/// The set of arguments for HyperVReplicationPolicy.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_hyper_vreplication_policy_hyper_vreplication_policy_args_doc}
class const HyperVReplicationPolicyArgs({
  /// Specifies the frequency at which to create application consistent recovery points.
  required final pulumi.Input<int>
  applicationConsistentSnapshotFrequencyInHours,

  /// The name of the replication policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The duration in hours for which the recovery points need to be stored.
  required final pulumi.Input<int> recoveryPointRetentionInHours,

  /// The id of the vault that should be updated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultId,

  /// Specifies how frequently data should be synchronized between source and target locations. Possible values are `30` and `300`.
  required final pulumi.Input<int> replicationIntervalInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConsistentSnapshotFrequencyInHours':
          applicationConsistentSnapshotFrequencyInHours,
      'name': ?name,
      'recoveryPointRetentionInHours': recoveryPointRetentionInHours,
      'recoveryVaultId': recoveryVaultId,
      'replicationIntervalInSeconds': replicationIntervalInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConsistentSnapshotFrequencyInHours: pulumi.decodeInput(
        map['applicationConsistentSnapshotFrequencyInHours'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryPointRetentionInHours: pulumi.decodeInput(
        map['recoveryPointRetentionInHours'],
        pulumi.decodeInt,
      ),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
      replicationIntervalInSeconds: pulumi.decodeInput(
        map['replicationIntervalInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
