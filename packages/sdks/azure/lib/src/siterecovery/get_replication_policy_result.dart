// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReplicationPolicy.
class const GetReplicationPolicyResult({
  /// Specifies the frequency (in minutes) at which to create application consistent recovery.
  final int? applicationConsistentSnapshotFrequencyInMinutes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The duration in minutes for which the recovery points need to be stored.
  final int? recoveryPointRetentionInMinutes,
  final String? recoveryVaultName,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConsistentSnapshotFrequencyInMinutes':
          ?applicationConsistentSnapshotFrequencyInMinutes,
      'id': ?id,
      'name': ?name,
      'recoveryPointRetentionInMinutes': ?recoveryPointRetentionInMinutes,
      'recoveryVaultName': ?recoveryVaultName,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConsistentSnapshotFrequencyInMinutes: pulumi.decodeOptional(
        map['applicationConsistentSnapshotFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recoveryPointRetentionInMinutes: pulumi.decodeOptional(
        map['recoveryPointRetentionInMinutes'],
        pulumi.decodeInt,
      ),
      recoveryVaultName: pulumi.decodeOptional(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
