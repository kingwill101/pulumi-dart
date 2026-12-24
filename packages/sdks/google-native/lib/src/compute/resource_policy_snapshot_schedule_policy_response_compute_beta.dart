// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_retention_policy_response_compute_beta.dart';
import 'resource_policy_snapshot_schedule_policy_schedule_response_compute_beta.dart';
import 'resource_policy_snapshot_schedule_policy_snapshot_properties_response_compute_beta.dart';

/// A snapshot schedule policy specifies when and how frequently snapshots are to be created for the target disk. Also specifies how many and how long these scheduled snapshots should be retained.
class const ResourcePolicySnapshotSchedulePolicyResponseComputeBeta({
  /// Retention policy applied to snapshots created by this resource policy.
  required final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponseComputeBeta
  >
  retentionPolicy,

  /// A Vm Maintenance Policy specifies what kind of infrastructure maintenance we are allowed to perform on this VM and when. Schedule that is applied to disks covered by this policy.
  required final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeBeta
  >
  schedule,

  /// Properties with which snapshots are created such as labels, encryption keys.
  required final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeBeta
  >
  snapshotProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPolicy':
          pulumi.Input.mapInputValue<
            ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponseComputeBeta,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'schedule':
          pulumi.Input.mapInputValue<
            ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeBeta,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'snapshotProperties':
          pulumi.Input.mapInputValue<
            ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeBeta,
            Map<String, dynamic>
          >(snapshotProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPolicy: pulumi.decodeObjectInput(
        map['retentionPolicy'],
        ResourcePolicySnapshotSchedulePolicyRetentionPolicyResponseComputeBeta
            .fromMap,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeBeta.fromMap,
      ),
      snapshotProperties: pulumi.decodeObjectInput(
        map['snapshotProperties'],
        ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
