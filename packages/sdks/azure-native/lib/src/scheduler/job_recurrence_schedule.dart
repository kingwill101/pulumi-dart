// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';
import 'job_recurrence_schedule_monthly_occurrence.dart';

class const JobRecurrenceSchedule({
  /// Gets or sets the hours of the day that the job should execute at.
  final pulumi.Input<List<int>?>? hours,

  /// Gets or sets the minutes of the hour that the job should execute at.
  final pulumi.Input<List<int>?>? minutes,

  /// Gets or sets the days of the month that the job should execute on. Must be between 1 and 31.
  final pulumi.Input<List<int>?>? monthDays,

  /// Gets or sets the occurrences of days within a month.
  final pulumi.Input<List<JobRecurrenceScheduleMonthlyOccurrence>?>?
  monthlyOccurrences,

  /// Gets or sets the days of the week that the job should execute on.
  final pulumi.Input<List<DayOfWeek>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': ?hours,
      'minutes': ?minutes,
      'monthDays': ?monthDays,
      'monthlyOccurrences':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobRecurrenceScheduleMonthlyOccurrence>,
            List<Map<String, dynamic>>
          >(
            monthlyOccurrences,
            (value) =>
                pulumi.Input.encodeList<
                  JobRecurrenceScheduleMonthlyOccurrence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weekDays':
          ?pulumi.Input.mapOptionalInputValue<List<DayOfWeek>, List<String>>(
            weekDays,
            (value) => pulumi.Input.encodeList<DayOfWeek, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeOptionalInput(
        map['hours'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      minutes: pulumi.decodeOptionalInput(
        map['minutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthDays: pulumi.decodeOptionalInput(
        map['monthDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthlyOccurrences: pulumi.decodeOptionalInput(
        map['monthlyOccurrences'],
        (value) => pulumi.decodeObjectList(
          value,
          JobRecurrenceScheduleMonthlyOccurrence.fromMap,
        ),
      ),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeEnumList(value, DayOfWeek.fromValue),
      ),
    );
  }
}
