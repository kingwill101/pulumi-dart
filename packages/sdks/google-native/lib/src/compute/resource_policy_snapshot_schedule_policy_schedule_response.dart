// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_daily_cycle_response.dart';
import 'resource_policy_hourly_cycle_response.dart';
import 'resource_policy_weekly_cycle_response.dart';

/// A schedule for disks where the schedueled operations are performed.
class const ResourcePolicySnapshotSchedulePolicyScheduleResponse({
  required final pulumi.Input<ResourcePolicyDailyCycleResponse> dailySchedule,
  required final pulumi.Input<ResourcePolicyHourlyCycleResponse> hourlySchedule,
  required final pulumi.Input<ResourcePolicyWeeklyCycleResponse> weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyDailyCycleResponse,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyHourlyCycleResponse,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyWeeklyCycleResponse,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeObjectInput(
        map['dailySchedule'],
        ResourcePolicyDailyCycleResponse.fromMap,
      ),
      hourlySchedule: pulumi.decodeObjectInput(
        map['hourlySchedule'],
        ResourcePolicyHourlyCycleResponse.fromMap,
      ),
      weeklySchedule: pulumi.decodeObjectInput(
        map['weeklySchedule'],
        ResourcePolicyWeeklyCycleResponse.fromMap,
      ),
    );
  }
}
