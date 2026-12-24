// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_daily_cycle_compute_v1.dart';
import 'resource_policy_hourly_cycle_compute_v1.dart';
import 'resource_policy_weekly_cycle_compute_v1.dart';

/// A schedule for disks where the schedueled operations are performed.
class const ResourcePolicySnapshotSchedulePolicyScheduleComputeV1({
  final pulumi.Input<ResourcePolicyDailyCycleComputeV1?>? dailySchedule,
  final pulumi.Input<ResourcePolicyHourlyCycleComputeV1?>? hourlySchedule,
  final pulumi.Input<ResourcePolicyWeeklyCycleComputeV1?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyDailyCycleComputeV1,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyHourlyCycleComputeV1,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyWeeklyCycleComputeV1,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        ResourcePolicyDailyCycleComputeV1.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        ResourcePolicyHourlyCycleComputeV1.fromMap,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        ResourcePolicyWeeklyCycleComputeV1.fromMap,
      ),
    );
  }
}
