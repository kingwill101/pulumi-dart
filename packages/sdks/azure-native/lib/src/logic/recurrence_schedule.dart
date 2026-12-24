// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'days_of_week.dart';
import 'recurrence_schedule_occurrence.dart';

/// The recurrence schedule.
class const RecurrenceSchedule({
  /// The hours.
  final pulumi.Input<List<int>?>? hours,

  /// The minutes.
  final pulumi.Input<List<int>?>? minutes,

  /// The month days.
  final pulumi.Input<List<int>?>? monthDays,

  /// The monthly occurrences.
  final pulumi.Input<List<RecurrenceScheduleOccurrence>?>? monthlyOccurrences,

  /// The days of the week.
  final pulumi.Input<List<DaysOfWeek>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': ?hours,
      'minutes': ?minutes,
      'monthDays': ?monthDays,
      'monthlyOccurrences':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecurrenceScheduleOccurrence>,
            List<Map<String, dynamic>>
          >(
            monthlyOccurrences,
            (value) =>
                pulumi.Input.encodeList<
                  RecurrenceScheduleOccurrence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weekDays':
          ?pulumi.Input.mapOptionalInputValue<List<DaysOfWeek>, List<String>>(
            weekDays,
            (value) => pulumi.Input.encodeList<DaysOfWeek, String>(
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
          RecurrenceScheduleOccurrence.fromMap,
        ),
      ),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeEnumList(value, DaysOfWeek.fromValue),
      ),
    );
  }
}
