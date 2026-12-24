// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_snapshot_schedule_policy_schedule_weekly_schedule_day_of_week.dart';

class const ResourcePolicySnapshotSchedulePolicyScheduleWeeklySchedule({
  /// May contain up to seven (one for each day of the week) snapshot times.
  /// Structure is documented below.
  required final pulumi.Input<
    List<ResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek>
  >
  dayOfWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeeks':
          pulumi.Input.mapInputValue<
            List<
              ResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek
            >,
            List<Map<String, dynamic>>
          >(
            dayOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek,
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
          ResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek
              .fromMap,
        ),
      ),
    );
  }
}
