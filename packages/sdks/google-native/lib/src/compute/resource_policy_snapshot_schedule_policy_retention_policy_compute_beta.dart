// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_retention_policy_on_source_disk_delete_compute_beta.dart';

/// Policy for retention of scheduled snapshots.
class const ResourcePolicySnapshotSchedulePolicyRetentionPolicyComputeBeta({
  /// Maximum age of the snapshot that is allowed to be kept.
  final pulumi.Input<int?>? maxRetentionDays,

  /// Specifies the behavior to apply to scheduled snapshots when the source disk is deleted.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDeleteComputeBeta?
  >?
  onSourceDiskDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxRetentionDays': ?maxRetentionDays,
      'onSourceDiskDelete':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDeleteComputeBeta,
            String
          >(onSourceDiskDelete, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRetentionDays: pulumi.decodeOptionalInput(
        map['maxRetentionDays'],
        pulumi.decodeInt,
      ),
      onSourceDiskDelete: pulumi.decodeEnumOptionalInput(
        map['onSourceDiskDelete'],
        ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDeleteComputeBeta
            .fromValue,
      ),
    );
  }
}
