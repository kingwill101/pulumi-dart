// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_time_of_day_response_alloydb_v1alpha.dart';

/// A weekly schedule starts a backup at prescribed start times within a day, for the specified days of the week. The weekly schedule message is flexible and can be used to create many types of schedules. For example, to have a daily backup that starts at 22:00, configure the `start_times` field to have one element "22:00" and the `days_of_week` field to have all seven days of the week.
class const WeeklyScheduleResponseAlloydbV1alpha({
  /// The days of the week to perform a backup. If this field is left empty, the default of every day of the week is used.
  required final pulumi.Input<List<String>> daysOfWeek,

  /// The times during the day to start a backup. The start times are assumed to be in UTC and to be an exact hour (e.g., 04:00:00). If no start times are provided, a single fixed start time is chosen arbitrarily.
  required final pulumi.Input<List<GoogleTypeTimeOfDayResponseAlloydbV1alpha>>
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeek': daysOfWeek,
      'startTimes':
          pulumi.Input.mapInputValue<
            List<GoogleTypeTimeOfDayResponseAlloydbV1alpha>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleTypeTimeOfDayResponseAlloydbV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeek: pulumi.decodeInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleTypeTimeOfDayResponseAlloydbV1alpha.fromMap,
        ),
      ),
    );
  }
}
