// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VMWareReplicationPolicy resources.
class const VMWareReplicationPolicyState({
  /// Specifies the frequency at which to create application consistent recovery points. Must between `0` to `720`.
  final pulumi.Input<int?>? applicationConsistentSnapshotFrequencyInMinutes,

  /// The name which should be used for this Classic Replication Policy. Changing this forces a new Replication Policy to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the period up to which the recovery points will be retained. Must between `0` to `21600`.
  final pulumi.Input<int?>? recoveryPointRetentionInMinutes,

  /// ID of the Recovery Services Vault. Changing this forces a new Replication Policy to be created.
  final pulumi.Input<String?>? recoveryVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConsistentSnapshotFrequencyInMinutes':
          ?applicationConsistentSnapshotFrequencyInMinutes,
      'name': ?name,
      'recoveryPointRetentionInMinutes': ?recoveryPointRetentionInMinutes,
      'recoveryVaultId': ?recoveryVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConsistentSnapshotFrequencyInMinutes: pulumi
          .decodeOptionalInput(
            map['applicationConsistentSnapshotFrequencyInMinutes'],
            pulumi.decodeInt,
          ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryPointRetentionInMinutes: pulumi.decodeOptionalInput(
        map['recoveryPointRetentionInMinutes'],
        pulumi.decodeInt,
      ),
      recoveryVaultId: pulumi.decodeOptionalInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
