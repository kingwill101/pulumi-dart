// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_v_mware_replication_policy_vmware_replication_policy_args_doc}
/// The set of arguments for VMWareReplicationPolicy.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_v_mware_replication_policy_vmware_replication_policy_args_doc}
class const VMWareReplicationPolicyArgs({
  /// Specifies the frequency at which to create application consistent recovery points. Must between `0` to `720`.
  required final pulumi.Input<int>
  applicationConsistentSnapshotFrequencyInMinutes,

  /// The name which should be used for this Classic Replication Policy. Changing this forces a new Replication Policy to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the period up to which the recovery points will be retained. Must between `0` to `21600`.
  required final pulumi.Input<int> recoveryPointRetentionInMinutes,

  /// ID of the Recovery Services Vault. Changing this forces a new Replication Policy to be created.
  required final pulumi.Input<String> recoveryVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConsistentSnapshotFrequencyInMinutes':
          applicationConsistentSnapshotFrequencyInMinutes,
      'name': ?name,
      'recoveryPointRetentionInMinutes': recoveryPointRetentionInMinutes,
      'recoveryVaultId': recoveryVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConsistentSnapshotFrequencyInMinutes: pulumi.decodeInput(
        map['applicationConsistentSnapshotFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryPointRetentionInMinutes: pulumi.decodeInput(
        map['recoveryPointRetentionInMinutes'],
        pulumi.decodeInt,
      ),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
