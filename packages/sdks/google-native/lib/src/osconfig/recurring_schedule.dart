// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monthly_schedule.dart';
import 'recurring_schedule_frequency.dart';
import 'time_of_day.dart';
import 'time_zone.dart';
import 'weekly_schedule.dart';

/// Sets the time for recurring patch deployments.
class const RecurringSchedule({
  /// Optional. The end time at which a recurring patch deployment schedule is no longer active.
  final pulumi.Input<String?>? endTime,

  /// The frequency unit of this recurring schedule.
  required final pulumi.Input<RecurringScheduleFrequency> frequency,

  /// Schedule with monthly executions.
  required final pulumi.Input<MonthlySchedule> monthly,

  /// Optional. The time that the recurring schedule becomes effective. Defaults to `create_time` of the patch deployment.
  final pulumi.Input<String?>? startTime,

  /// Time of the day to run a recurring deployment.
  required final pulumi.Input<TimeOfDay> timeOfDay,

  /// Defines the time zone that `time_of_day` is relative to. The rules for daylight saving time are determined by the chosen time zone.
  required final pulumi.Input<TimeZone> timeZone,

  /// Schedule with weekly executions.
  required final pulumi.Input<WeeklySchedule> weekly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'frequency':
          pulumi.Input.mapInputValue<RecurringScheduleFrequency, String>(
            frequency,
            (value) => value.wireValue,
          ),
      'monthly':
          pulumi.Input.mapInputValue<MonthlySchedule, Map<String, dynamic>>(
            monthly,
            (value) => value.toMap(),
          ),
      'startTime': ?startTime,
      'timeOfDay': pulumi.Input.mapInputValue<TimeOfDay, Map<String, dynamic>>(
        timeOfDay,
        (value) => value.toMap(),
      ),
      'timeZone': pulumi.Input.mapInputValue<TimeZone, Map<String, dynamic>>(
        timeZone,
        (value) => value.toMap(),
      ),
      'weekly':
          pulumi.Input.mapInputValue<WeeklySchedule, Map<String, dynamic>>(
            weekly,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeEnumInput(
        map['frequency'],
        RecurringScheduleFrequency.fromValue,
      ),
      monthly: pulumi.decodeObjectInput(
        map['monthly'],
        MonthlySchedule.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeOfDay: pulumi.decodeObjectInput(map['timeOfDay'], TimeOfDay.fromMap),
      timeZone: pulumi.decodeObjectInput(map['timeZone'], TimeZone.fromMap),
      weekly: pulumi.decodeObjectInput(map['weekly'], WeeklySchedule.fromMap),
    );
  }
}
