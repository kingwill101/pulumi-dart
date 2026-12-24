// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'weekly_schedule_day_of_week.dart';

/// Represents a weekly schedule.
class const WeeklySchedule({
  /// Day of the week.
  required final pulumi.Input<WeeklyScheduleDayOfWeek> dayOfWeek,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': pulumi.Input.mapInputValue<WeeklyScheduleDayOfWeek, String>(
        dayOfWeek,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumInput(
        map['dayOfWeek'],
        WeeklyScheduleDayOfWeek.fromValue,
      ),
    );
  }
}
