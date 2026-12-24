// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';

/// Weekly schedule.
class const WeeklySchedule({
  /// Schedule run days.
  final pulumi.Input<List<DayOfWeek>?>? scheduleRunDays,

  /// List of times of day this schedule has to be run.
  final pulumi.Input<List<String>?>? scheduleRunTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduleRunDays':
          ?pulumi.Input.mapOptionalInputValue<List<DayOfWeek>, List<String>>(
            scheduleRunDays,
            (value) => pulumi.Input.encodeList<DayOfWeek, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'scheduleRunTimes': ?scheduleRunTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleRunDays: pulumi.decodeOptionalInput(
        map['scheduleRunDays'],
        (value) => pulumi.decodeEnumList(value, DayOfWeek.fromValue),
      ),
      scheduleRunTimes: pulumi.decodeOptionalInput(
        map['scheduleRunTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
