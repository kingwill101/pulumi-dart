// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_daily_cycle_response_compute_beta.dart';
import 'resource_policy_hourly_cycle_response_compute_beta.dart';
import 'resource_policy_weekly_cycle_response_compute_beta.dart';

/// A schedule for disks where the schedueled operations are performed.
class const ResourcePolicySnapshotSchedulePolicyScheduleResponseComputeBeta({
  required final pulumi.Input<ResourcePolicyDailyCycleResponseComputeBeta>
  dailySchedule,
  required final pulumi.Input<ResourcePolicyHourlyCycleResponseComputeBeta>
  hourlySchedule,
  required final pulumi.Input<ResourcePolicyWeeklyCycleResponseComputeBeta>
  weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyDailyCycleResponseComputeBeta,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyHourlyCycleResponseComputeBeta,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyWeeklyCycleResponseComputeBeta,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeObjectInput(
        map['dailySchedule'],
        ResourcePolicyDailyCycleResponseComputeBeta.fromMap,
      ),
      hourlySchedule: pulumi.decodeObjectInput(
        map['hourlySchedule'],
        ResourcePolicyHourlyCycleResponseComputeBeta.fromMap,
      ),
      weeklySchedule: pulumi.decodeObjectInput(
        map['weeklySchedule'],
        ResourcePolicyWeeklyCycleResponseComputeBeta.fromMap,
      ),
    );
  }
}
