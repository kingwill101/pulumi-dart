// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly schedule.
class const WeeklyScheduleResponse({
  /// Schedule run days.
  final pulumi.Input<List<String>?>? scheduleRunDays,

  /// List of times of day this schedule has to be run.
  final pulumi.Input<List<String>?>? scheduleRunTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduleRunDays': ?scheduleRunDays,
      'scheduleRunTimes': ?scheduleRunTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleRunDays: pulumi.decodeOptionalInput(
        map['scheduleRunDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduleRunTimes: pulumi.decodeOptionalInput(
        map['scheduleRunTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
