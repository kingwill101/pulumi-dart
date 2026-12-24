// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_automated_backup_policy_weekly_schedule_start_time.dart';

class const ClusterAutomatedBackupPolicyWeeklySchedule({
  /// The days of the week to perform a backup. At least one day of the week must be provided.
  /// Each value may be one of: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// The times during the day to start a backup. At least one start time must be provided. The start times are assumed to be in UTC and to be an exact hour (e.g., 04:00:00).
  /// Structure is documented below.
  required final pulumi.Input<
    List<ClusterAutomatedBackupPolicyWeeklyScheduleStartTime>
  >
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': ?daysOfWeeks,
      'startTimes':
          pulumi.Input.mapInputValue<
            List<ClusterAutomatedBackupPolicyWeeklyScheduleStartTime>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterAutomatedBackupPolicyWeeklyScheduleStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterAutomatedBackupPolicyWeeklyScheduleStartTime.fromMap,
        ),
      ),
    );
  }
}
