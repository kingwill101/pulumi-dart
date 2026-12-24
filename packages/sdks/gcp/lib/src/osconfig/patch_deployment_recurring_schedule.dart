// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_deployment_recurring_schedule_monthly.dart';
import 'patch_deployment_recurring_schedule_time_of_day.dart';
import 'patch_deployment_recurring_schedule_time_zone.dart';
import 'patch_deployment_recurring_schedule_weekly.dart';

class const PatchDeploymentRecurringSchedule({
  /// The end time at which a recurring patch deployment schedule is no longer active.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? endTime,

  /// (Output)
  /// The time the last patch job ran successfully.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? lastExecuteTime,

  /// Schedule with monthly executions.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentRecurringScheduleMonthly?>? monthly,

  /// (Output)
  /// The time the next patch job is scheduled to run.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? nextExecuteTime,

  /// The time that the recurring schedule becomes effective. Defaults to createTime of the patch deployment.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? startTime,

  /// Time of the day to run a recurring deployment.
  /// Structure is documented below.
  required final pulumi.Input<PatchDeploymentRecurringScheduleTimeOfDay>
  timeOfDay,

  /// Defines the time zone that timeOfDay is relative to. The rules for daylight saving time are
  /// determined by the chosen time zone.
  /// Structure is documented below.
  required final pulumi.Input<PatchDeploymentRecurringScheduleTimeZone>
  timeZone,

  /// Schedule with weekly executions.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentRecurringScheduleWeekly?>? weekly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'lastExecuteTime': ?lastExecuteTime,
      'monthly':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentRecurringScheduleMonthly,
            Map<String, dynamic>
          >(monthly, (value) => value.toMap()),
      'nextExecuteTime': ?nextExecuteTime,
      'startTime': ?startTime,
      'timeOfDay':
          pulumi.Input.mapInputValue<
            PatchDeploymentRecurringScheduleTimeOfDay,
            Map<String, dynamic>
          >(timeOfDay, (value) => value.toMap()),
      'timeZone':
          pulumi.Input.mapInputValue<
            PatchDeploymentRecurringScheduleTimeZone,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
      'weekly':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentRecurringScheduleWeekly,
            Map<String, dynamic>
          >(weekly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      lastExecuteTime: pulumi.decodeOptionalInput(
        map['lastExecuteTime'],
        pulumi.decodeString,
      ),
      monthly: pulumi.decodeOptionalObjectInput(
        map['monthly'],
        PatchDeploymentRecurringScheduleMonthly.fromMap,
      ),
      nextExecuteTime: pulumi.decodeOptionalInput(
        map['nextExecuteTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeOfDay: pulumi.decodeObjectInput(
        map['timeOfDay'],
        PatchDeploymentRecurringScheduleTimeOfDay.fromMap,
      ),
      timeZone: pulumi.decodeObjectInput(
        map['timeZone'],
        PatchDeploymentRecurringScheduleTimeZone.fromMap,
      ),
      weekly: pulumi.decodeOptionalObjectInput(
        map['weekly'],
        PatchDeploymentRecurringScheduleWeekly.fromMap,
      ),
    );
  }
}
