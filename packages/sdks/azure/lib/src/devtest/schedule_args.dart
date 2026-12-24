// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_daily_recurrence.dart';
import 'schedule_hourly_recurrence.dart';
import 'schedule_notification_settings.dart';
import 'schedule_weekly_recurrence.dart';

/// {@template pulumi_devtest_schedule_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_devtest_schedule_schedule_args_doc}
class const ScheduleArgs({
  /// The properties of a daily schedule. If the schedule occurs once each day of the week, specify the daily recurrence. A `dailyRecurrence` block as defined below.
  final pulumi.Input<ScheduleDailyRecurrence?>? dailyRecurrence,

  /// The properties of an hourly schedule. If the schedule occurs multiple times a day, specify the hourly recurrence. A `hourlyRecurrence` block as defined below.
  final pulumi.Input<ScheduleHourlyRecurrence?>? hourlyRecurrence,

  /// The name of the dev test lab. Changing this forces a new resource to be created.
  required final pulumi.Input<String> labName,

  /// The location where the schedule is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the dev test lab schedule. Valid value for name depends on the `taskType`. For instance for taskType `LabVmsStartupTask` the name needs to be `LabVmAutoStart`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The notification setting of a schedule. A `notificationSettings` block as defined below.
  required final pulumi.Input<ScheduleNotificationSettings>
  notificationSettings,

  /// The name of the resource group in which to create the dev test lab schedule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The status of this schedule. Possible values are `Enabled` and `Disabled`. Defaults to `Disabled`.
  final pulumi.Input<String?>? status,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The task type of the schedule. Possible values include `LabVmsShutdownTask` and `LabVmAutoStart`.
  required final pulumi.Input<String> taskType,

  /// The time zone ID (e.g. Pacific Standard time).
  required final pulumi.Input<String> timeZoneId,

  /// The properties of a weekly schedule. If the schedule occurs only some days of the week, specify the weekly recurrence. A `weeklyRecurrence` block as defined below.
  final pulumi.Input<ScheduleWeeklyRecurrence?>? weeklyRecurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleDailyRecurrence,
            Map<String, dynamic>
          >(dailyRecurrence, (value) => value.toMap()),
      'hourlyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleHourlyRecurrence,
            Map<String, dynamic>
          >(hourlyRecurrence, (value) => value.toMap()),
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'notificationSettings':
          pulumi.Input.mapInputValue<
            ScheduleNotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'tags': ?tags,
      'taskType': taskType,
      'timeZoneId': timeZoneId,
      'weeklyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleWeeklyRecurrence,
            Map<String, dynamic>
          >(weeklyRecurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyRecurrence: pulumi.decodeOptionalObjectInput(
        map['dailyRecurrence'],
        ScheduleDailyRecurrence.fromMap,
      ),
      hourlyRecurrence: pulumi.decodeOptionalObjectInput(
        map['hourlyRecurrence'],
        ScheduleHourlyRecurrence.fromMap,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationSettings: pulumi.decodeObjectInput(
        map['notificationSettings'],
        ScheduleNotificationSettings.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
      timeZoneId: pulumi.decodeInput(map['timeZoneId'], pulumi.decodeString),
      weeklyRecurrence: pulumi.decodeOptionalObjectInput(
        map['weeklyRecurrence'],
        ScheduleWeeklyRecurrence.fromMap,
      ),
    );
  }
}
