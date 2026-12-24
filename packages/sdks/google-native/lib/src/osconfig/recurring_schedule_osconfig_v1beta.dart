// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monthly_schedule_osconfig_v1beta.dart';
import 'recurring_schedule_frequency_osconfig_v1beta.dart';
import 'time_of_day_osconfig_v1beta.dart';
import 'time_zone_osconfig_v1beta.dart';
import 'weekly_schedule_osconfig_v1beta.dart';

/// Sets the time for recurring patch deployments.
class const RecurringScheduleOsconfigV1beta({
  /// Optional. The end time at which a recurring patch deployment schedule is no longer active.
  final pulumi.Input<String?>? endTime,

  /// The frequency unit of this recurring schedule.
  required final pulumi.Input<RecurringScheduleFrequencyOsconfigV1beta>
  frequency,

  /// Schedule with monthly executions.
  required final pulumi.Input<MonthlyScheduleOsconfigV1beta> monthly,

  /// Optional. The time that the recurring schedule becomes effective. Defaults to `create_time` of the patch deployment.
  final pulumi.Input<String?>? startTime,

  /// Time of the day to run a recurring deployment.
  required final pulumi.Input<TimeOfDayOsconfigV1beta> timeOfDay,

  /// Defines the time zone that `time_of_day` is relative to. The rules for daylight saving time are determined by the chosen time zone.
  required final pulumi.Input<TimeZoneOsconfigV1beta> timeZone,

  /// Schedule with weekly executions.
  required final pulumi.Input<WeeklyScheduleOsconfigV1beta> weekly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'frequency':
          pulumi.Input.mapInputValue<
            RecurringScheduleFrequencyOsconfigV1beta,
            String
          >(frequency, (value) => value.wireValue),
      'monthly':
          pulumi.Input.mapInputValue<
            MonthlyScheduleOsconfigV1beta,
            Map<String, dynamic>
          >(monthly, (value) => value.toMap()),
      'startTime': ?startTime,
      'timeOfDay':
          pulumi.Input.mapInputValue<
            TimeOfDayOsconfigV1beta,
            Map<String, dynamic>
          >(timeOfDay, (value) => value.toMap()),
      'timeZone':
          pulumi.Input.mapInputValue<
            TimeZoneOsconfigV1beta,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
      'weekly':
          pulumi.Input.mapInputValue<
            WeeklyScheduleOsconfigV1beta,
            Map<String, dynamic>
          >(weekly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeEnumInput(
        map['frequency'],
        RecurringScheduleFrequencyOsconfigV1beta.fromValue,
      ),
      monthly: pulumi.decodeObjectInput(
        map['monthly'],
        MonthlyScheduleOsconfigV1beta.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeOfDay: pulumi.decodeObjectInput(
        map['timeOfDay'],
        TimeOfDayOsconfigV1beta.fromMap,
      ),
      timeZone: pulumi.decodeObjectInput(
        map['timeZone'],
        TimeZoneOsconfigV1beta.fromMap,
      ),
      weekly: pulumi.decodeObjectInput(
        map['weekly'],
        WeeklyScheduleOsconfigV1beta.fromMap,
      ),
    );
  }
}
