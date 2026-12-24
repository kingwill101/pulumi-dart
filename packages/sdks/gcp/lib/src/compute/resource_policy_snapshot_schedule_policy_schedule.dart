// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_schedule_daily_schedule.dart';
import 'resource_policy_snapshot_schedule_policy_schedule_hourly_schedule.dart';
import 'resource_policy_snapshot_schedule_policy_schedule_weekly_schedule.dart';

class const ResourcePolicySnapshotSchedulePolicySchedule({
  /// The policy will execute every nth day at the specified time.
  /// Structure is documented below.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyScheduleDailySchedule?
  >?
  dailySchedule,

  /// The policy will execute every nth hour starting at the specified time.
  /// Structure is documented below.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule?
  >?
  hourlySchedule,

  /// Allows specifying a snapshot time for each day of the week.
  /// Structure is documented below.
  final pulumi.Input<
    ResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule?
  >?
  weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyScheduleDailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        ResourcePolicySnapshotSchedulePolicyScheduleDailySchedule.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        ResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule.fromMap,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        ResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule.fromMap,
      ),
    );
  }
}
