// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_retention_policy_response_compute_v1.dart';
import 'resource_policy_snapshot_schedule_policy_schedule_response_compute_v1.dart';
import 'resource_policy_snapshot_schedule_policy_snapshot_properties_response_compute_v1.dart';

/// A snapshot schedule policy specifies when and how frequently snapshots are to be created for the target disk. Also specifies how many and how long these scheduled snapshots should be retained.
class const ResourcePolicySnapshotSchedulePolicyResponseComputeV1({
  /// Retention policy applied to snapshots created by this resource policy.
  required final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponseComputeV1
  >
  retentionPolicy,

  /// A Vm Maintenance Policy specifies what kind of infrastructure maintenance we are allowed to perform on this VM and when. Schedule that is applied to disks covered by this policy.
  required final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeV1
  >
  schedule,

  /// Properties with which snapshots are created such as labels, encryption keys.
  required final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeV1
  >
  snapshotProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPolicy':
          pulumi.Input.mapInputValue<
            ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponseComputeV1,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'schedule':
          pulumi.Input.mapInputValue<
            ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeV1,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'snapshotProperties':
          pulumi.Input.mapInputValue<
            ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeV1,
            Map<String, dynamic>
          >(snapshotProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPolicy: pulumi.decodeObjectInput(
        map['retentionPolicy'],
        ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponseComputeV1
            .fromMap,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeV1.fromMap,
      ),
      snapshotProperties: pulumi.decodeObjectInput(
        map['snapshotProperties'],
        ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeV1
            .fromMap,
      ),
    );
  }
}
