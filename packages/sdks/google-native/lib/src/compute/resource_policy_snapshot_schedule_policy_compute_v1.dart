// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_retention_policy_compute_v1.dart';
import 'resource_policy_snapshot_schedule_policy_schedule_compute_v1.dart';
import 'resource_policy_snapshot_schedule_policy_snapshot_properties_compute_v1.dart';

/// A snapshot schedule policy specifies when and how frequently snapshots are to be created for the target disk. Also specifies how many and how long these scheduled snapshots should be retained.
class const ResourcePolicySnapshotSchedulePolicyComputeV1({
  /// Retention policy applied to snapshots created by this resource policy.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyRetentionPolicyComputeV1?
  >?
  retentionPolicy,

  /// A Vm Maintenance Policy specifies what kind of infrastructure maintenance we are allowed to perform on this VM and when. Schedule that is applied to disks covered by this policy.
  final pulumi.Input<ResourcePolicySnapshotSchedulePolicyScheduleComputeV1?>?
  schedule,

  /// Properties with which snapshots are created such as labels, encryption keys.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicySnapshotPropertiesComputeV1?
  >?
  snapshotProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyRetentionPolicyComputeV1,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyScheduleComputeV1,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'snapshotProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicySnapshotPropertiesComputeV1,
            Map<String, dynamic>
          >(snapshotProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        ResourcePolicySnapshotSchedulePolicyRetentionPolicyComputeV1.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ResourcePolicySnapshotSchedulePolicyScheduleComputeV1.fromMap,
      ),
      snapshotProperties: pulumi.decodeOptionalObjectInput(
        map['snapshotProperties'],
        ResourcePolicySnapshotSchedulePolicySnapshotPropertiesComputeV1.fromMap,
      ),
    );
  }
}
