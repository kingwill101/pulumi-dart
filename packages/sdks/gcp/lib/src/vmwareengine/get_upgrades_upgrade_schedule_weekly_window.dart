// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_upgrades_upgrade_schedule_weekly_window_start_time.dart';

class const GetUpgradesUpgradeScheduleWeeklyWindow({
  /// Day of the week for this window.
  required final pulumi.Input<String> dayOfWeek,

  /// The duration of the window in seconds.
  required final pulumi.Input<String> duration,

  /// Start of the edit window (RFC3339).
  required final pulumi.Input<
    List<GetUpgradesUpgradeScheduleWeeklyWindowStartTime>
  >
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'duration': duration,
      'startTimes':
          pulumi.Input.mapInputValue<
            List<GetUpgradesUpgradeScheduleWeeklyWindowStartTime>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetUpgradesUpgradeScheduleWeeklyWindowStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUpgradesUpgradeScheduleWeeklyWindowStartTime.fromMap,
        ),
      ),
    );
  }
}
