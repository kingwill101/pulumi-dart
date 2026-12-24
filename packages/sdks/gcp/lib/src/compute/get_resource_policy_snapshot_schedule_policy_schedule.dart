// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_policy_snapshot_schedule_policy_schedule_daily_schedule.dart';
import 'get_resource_policy_snapshot_schedule_policy_schedule_hourly_schedule.dart';
import 'get_resource_policy_snapshot_schedule_policy_schedule_weekly_schedule.dart';

class const GetResourcePolicySnapshotSchedulePolicySchedule({
  /// The policy will execute every nth day at the specified time.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicyScheduleDailySchedule>
  >
  dailySchedules,

  /// The policy will execute every nth hour starting at the specified time.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule>
  >
  hourlySchedules,

  /// Allows specifying a snapshot time for each day of the week.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule>
  >
  weeklySchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedules':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicySnapshotSchedulePolicyScheduleDailySchedule>,
            List<Map<String, dynamic>>
          >(
            dailySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicyScheduleDailySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hourlySchedules':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule>,
            List<Map<String, dynamic>>
          >(
            hourlySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklySchedules':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule>,
            List<Map<String, dynamic>>
          >(
            weeklySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedules: pulumi.decodeInput(
        map['dailySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicyScheduleDailySchedule.fromMap,
        ),
      ),
      hourlySchedules: pulumi.decodeInput(
        map['hourlySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule.fromMap,
        ),
      ),
      weeklySchedules: pulumi.decodeInput(
        map['weeklySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule.fromMap,
        ),
      ),
    );
  }
}
