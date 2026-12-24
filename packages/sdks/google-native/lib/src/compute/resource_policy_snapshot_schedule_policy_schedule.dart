// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_daily_cycle.dart';
import 'resource_policy_hourly_cycle.dart';
import 'resource_policy_weekly_cycle.dart';

/// A schedule for disks where the schedueled operations are performed.
class const ResourcePolicySnapshotSchedulePolicySchedule({
  final pulumi.Input<ResourcePolicyDailyCycle?>? dailySchedule,
  final pulumi.Input<ResourcePolicyHourlyCycle?>? hourlySchedule,
  final pulumi.Input<ResourcePolicyWeeklyCycle?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyDailyCycle,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyHourlyCycle,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyWeeklyCycle,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        ResourcePolicyDailyCycle.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        ResourcePolicyHourlyCycle.fromMap,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        ResourcePolicyWeeklyCycle.fromMap,
      ),
    );
  }
}
