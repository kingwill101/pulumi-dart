// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_policy_snapshot_schedule_policy_retention_policy.dart';
import 'get_resource_policy_snapshot_schedule_policy_schedule.dart';
import 'get_resource_policy_snapshot_schedule_policy_snapshot_property.dart';

class const GetResourcePolicySnapshotSchedulePolicy({
  /// Retention policy applied to snapshots created by this resource policy.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicyRetentionPolicy>
  >
  retentionPolicies,

  /// Contains one of an 'hourlySchedule', 'dailySchedule', or 'weeklySchedule'.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicySchedule>
  >
  schedules,

  /// Properties with which the snapshots are created, such as labels.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicySnapshotProperty>
  >
  snapshotProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPolicies':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicySnapshotSchedulePolicyRetentionPolicy>,
            List<Map<String, dynamic>>
          >(
            retentionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicyRetentionPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedules':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicySnapshotSchedulePolicySchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'snapshotProperties':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicySnapshotSchedulePolicySnapshotProperty>,
            List<Map<String, dynamic>>
          >(
            snapshotProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicySnapshotProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPolicies: pulumi.decodeInput(
        map['retentionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicyRetentionPolicy.fromMap,
        ),
      ),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicySchedule.fromMap,
        ),
      ),
      snapshotProperties: pulumi.decodeInput(
        map['snapshotProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicySnapshotProperty.fromMap,
        ),
      ),
    );
  }
}
