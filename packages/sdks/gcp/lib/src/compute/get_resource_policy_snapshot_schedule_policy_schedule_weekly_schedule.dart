// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_policy_snapshot_schedule_policy_schedule_weekly_schedule_day_of_week.dart';

class const GetResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule({
  /// May contain up to seven (one for each day of the week) snapshot times.
  required final pulumi.Input<
    List<GetResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek>
  >
  dayOfWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeeks':
          pulumi.Input.mapInputValue<
            List<
              GetResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek
            >,
            List<Map<String, dynamic>>
          >(
            dayOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeeks: pulumi.decodeInput(
        map['dayOfWeeks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek
              .fromMap,
        ),
      ),
    );
  }
}
