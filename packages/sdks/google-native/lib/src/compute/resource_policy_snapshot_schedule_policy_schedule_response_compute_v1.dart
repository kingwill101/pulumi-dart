// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_daily_cycle_response_compute_v1.dart';
import 'resource_policy_hourly_cycle_response_compute_v1.dart';
import 'resource_policy_weekly_cycle_response_compute_v1.dart';

/// A schedule for disks where the schedueled operations are performed.
class const ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeV1({
  required final pulumi.Input<ResourcePolicyDailyCycleResponseComputeV1>
  dailySchedule,
  required final pulumi.Input<ResourcePolicyHourlyCycleResponseComputeV1>
  hourlySchedule,
  required final pulumi.Input<ResourcePolicyWeeklyCycleResponseComputeV1>
  weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyDailyCycleResponseComputeV1,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyHourlyCycleResponseComputeV1,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyWeeklyCycleResponseComputeV1,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeObjectInput(
        map['dailySchedule'],
        ResourcePolicyDailyCycleResponseComputeV1.fromMap,
      ),
      hourlySchedule: pulumi.decodeObjectInput(
        map['hourlySchedule'],
        ResourcePolicyHourlyCycleResponseComputeV1.fromMap,
      ),
      weeklySchedule: pulumi.decodeObjectInput(
        map['weeklySchedule'],
        ResourcePolicyWeeklyCycleResponseComputeV1.fromMap,
      ),
    );
  }
}
