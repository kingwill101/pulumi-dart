// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_retention_policy_on_policy_switch.dart';
import 'resource_policy_snapshot_schedule_policy_retention_policy_on_source_disk_delete.dart';

/// Policy for retention of scheduled snapshots.
class const ResourcePolicySnapshotSchedulePolicyRetentionPolicy({
  /// Maximum age of the snapshot that is allowed to be kept.
  final pulumi.Input<int?>? maxRetentionDays,
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnPolicySwitch?
  >?
  onPolicySwitch,

  /// Specifies the behavior to apply to scheduled snapshots when the source disk is deleted.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDelete?
  >?
  onSourceDiskDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxRetentionDays': ?maxRetentionDays,
      'onPolicySwitch':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnPolicySwitch,
            String
          >(onPolicySwitch, (value) => value.wireValue),
      'onSourceDiskDelete':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDelete,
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
      onPolicySwitch: pulumi.decodeEnumOptionalInput(
        map['onPolicySwitch'],
        ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnPolicySwitch
            .fromValue,
      ),
      onSourceDiskDelete: pulumi.decodeEnumOptionalInput(
        map['onSourceDiskDelete'],
        ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnSourceDiskDelete
            .fromValue,
      ),
    );
  }
}
