// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'absolute_monthly_schedule_response.dart';
import 'daily_schedule_response.dart';
import 'relative_monthly_schedule_response.dart';
import 'weekly_schedule_response.dart';

/// One and only one of the schedule types should be specified. Choose either 'daily', 'weekly', 'absoluteMonthly' or 'relativeMonthly' for your maintenance schedule.
class const ScheduleResponse({
  /// For schedules like: 'recur every month on the 15th' or 'recur every 3 months on the 20th'.
  final pulumi.Input<AbsoluteMonthlyScheduleResponse?>? absoluteMonthly,

  /// For schedules like: 'recur every day' or 'recur every 3 days'.
  final pulumi.Input<DailyScheduleResponse?>? daily,

  /// For schedules like: 'recur every month on the first Monday' or 'recur every 3 months on last Friday'.
  final pulumi.Input<RelativeMonthlyScheduleResponse?>? relativeMonthly,

  /// For schedules like: 'recur every Monday' or 'recur every 3 weeks on Wednesday'.
  final pulumi.Input<WeeklyScheduleResponse?>? weekly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'absoluteMonthly':
          ?pulumi.Input.mapOptionalInputValue<
            AbsoluteMonthlyScheduleResponse,
            Map<String, dynamic>
          >(absoluteMonthly, (value) => value.toMap()),
      'daily':
          ?pulumi.Input.mapOptionalInputValue<
            DailyScheduleResponse,
            Map<String, dynamic>
          >(daily, (value) => value.toMap()),
      'relativeMonthly':
          ?pulumi.Input.mapOptionalInputValue<
            RelativeMonthlyScheduleResponse,
            Map<String, dynamic>
          >(relativeMonthly, (value) => value.toMap()),
      'weekly':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyScheduleResponse,
            Map<String, dynamic>
          >(weekly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absoluteMonthly: pulumi.decodeOptionalObjectInput(
        map['absoluteMonthly'],
        AbsoluteMonthlyScheduleResponse.fromMap,
      ),
      daily: pulumi.decodeOptionalObjectInput(
        map['daily'],
        DailyScheduleResponse.fromMap,
      ),
      relativeMonthly: pulumi.decodeOptionalObjectInput(
        map['relativeMonthly'],
        RelativeMonthlyScheduleResponse.fromMap,
      ),
      weekly: pulumi.decodeOptionalObjectInput(
        map['weekly'],
        WeeklyScheduleResponse.fromMap,
      ),
    );
  }
}
