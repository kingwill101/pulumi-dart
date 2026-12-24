// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'weekly_schedule_day_of_week_osconfig_v1beta.dart';

/// Represents a weekly schedule.
class const WeeklyScheduleOsconfigV1beta({
  /// Day of the week.
  required final pulumi.Input<WeeklyScheduleDayOfWeekOsconfigV1beta> dayOfWeek,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          pulumi.Input.mapInputValue<
            WeeklyScheduleDayOfWeekOsconfigV1beta,
            String
          >(dayOfWeek, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumInput(
        map['dayOfWeek'],
        WeeklyScheduleDayOfWeekOsconfigV1beta.fromValue,
      ),
    );
  }
}
