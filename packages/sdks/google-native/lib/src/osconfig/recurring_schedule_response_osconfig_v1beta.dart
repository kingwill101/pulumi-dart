// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monthly_schedule_response_osconfig_v1beta.dart';
import 'time_of_day_response_osconfig_v1beta.dart';
import 'time_zone_response_osconfig_v1beta.dart';
import 'weekly_schedule_response_osconfig_v1beta.dart';

/// Sets the time for recurring patch deployments.
class const RecurringScheduleResponseOsconfigV1beta({
  /// Optional. The end time at which a recurring patch deployment schedule is no longer active.
  required final pulumi.Input<String> endTime,

  /// The frequency unit of this recurring schedule.
  required final pulumi.Input<String> frequency,

  /// The time the last patch job ran successfully.
  required final pulumi.Input<String> lastExecuteTime,

  /// Schedule with monthly executions.
  required final pulumi.Input<MonthlyScheduleResponseOsconfigV1beta> monthly,

  /// The time the next patch job is scheduled to run.
  required final pulumi.Input<String> nextExecuteTime,

  /// Optional. The time that the recurring schedule becomes effective. Defaults to `create_time` of the patch deployment.
  required final pulumi.Input<String> startTime,

  /// Time of the day to run a recurring deployment.
  required final pulumi.Input<TimeOfDayResponseOsconfigV1beta> timeOfDay,

  /// Defines the time zone that `time_of_day` is relative to. The rules for daylight saving time are determined by the chosen time zone.
  required final pulumi.Input<TimeZoneResponseOsconfigV1beta> timeZone,

  /// Schedule with weekly executions.
  required final pulumi.Input<WeeklyScheduleResponseOsconfigV1beta> weekly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'frequency': frequency,
      'lastExecuteTime': lastExecuteTime,
      'monthly':
          pulumi.Input.mapInputValue<
            MonthlyScheduleResponseOsconfigV1beta,
            Map<String, dynamic>
          >(monthly, (value) => value.toMap()),
      'nextExecuteTime': nextExecuteTime,
      'startTime': startTime,
      'timeOfDay':
          pulumi.Input.mapInputValue<
            TimeOfDayResponseOsconfigV1beta,
            Map<String, dynamic>
          >(timeOfDay, (value) => value.toMap()),
      'timeZone':
          pulumi.Input.mapInputValue<
            TimeZoneResponseOsconfigV1beta,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
      'weekly':
          pulumi.Input.mapInputValue<
            WeeklyScheduleResponseOsconfigV1beta,
            Map<String, dynamic>
          >(weekly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      lastExecuteTime: pulumi.decodeInput(
        map['lastExecuteTime'],
        pulumi.decodeString,
      ),
      monthly: pulumi.decodeObjectInput(
        map['monthly'],
        MonthlyScheduleResponseOsconfigV1beta.fromMap,
      ),
      nextExecuteTime: pulumi.decodeInput(
        map['nextExecuteTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      timeOfDay: pulumi.decodeObjectInput(
        map['timeOfDay'],
        TimeOfDayResponseOsconfigV1beta.fromMap,
      ),
      timeZone: pulumi.decodeObjectInput(
        map['timeZone'],
        TimeZoneResponseOsconfigV1beta.fromMap,
      ),
      weekly: pulumi.decodeObjectInput(
        map['weekly'],
        WeeklyScheduleResponseOsconfigV1beta.fromMap,
      ),
    );
  }
}
