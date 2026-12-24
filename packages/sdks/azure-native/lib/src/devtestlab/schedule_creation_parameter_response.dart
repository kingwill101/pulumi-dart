// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_details_response.dart';
import 'hour_details_response.dart';
import 'notification_settings_response.dart';
import 'week_details_response.dart';

/// Properties for creating a schedule.
class ScheduleCreationParameterResponse {
  /// If the schedule will occur once each day of the week, specify the daily recurrence.
  final pulumi.Input<DayDetailsResponse?>? dailyRecurrence;

  /// If the schedule will occur multiple times a day, specify the hourly recurrence.
  final pulumi.Input<HourDetailsResponse?>? hourlyRecurrence;

  /// The location of the new virtual machine or environment
  final pulumi.Input<String> location;

  /// The name of the virtual machine or environment
  final pulumi.Input<String?>? name;

  /// Notification settings.
  final pulumi.Input<NotificationSettingsResponse?>? notificationSettings;

  /// The status of the schedule (i.e. Enabled, Disabled)
  final pulumi.Input<String?>? status;

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The resource ID to which the schedule belongs
  final pulumi.Input<String?>? targetResourceId;

  /// The task type of the schedule (e.g. LabVmsShutdownTask, LabVmAutoStart).
  final pulumi.Input<String?>? taskType;

  /// The time zone ID (e.g. China Standard Time, Greenland Standard Time, Pacific Standard time, etc.). The possible values for this property can be found in `IReadOnlyCollection&lt;string&gt; TimeZoneConverter.TZConvert.KnownWindowsTimeZoneIds` (https://github.com/mattjohnsonpint/TimeZoneConverter/blob/main/README.md)
  final pulumi.Input<String?>? timeZoneId;

  /// If the schedule will occur only some days of the week, specify the weekly recurrence.
  final pulumi.Input<WeekDetailsResponse?>? weeklyRecurrence;

  /// Creates a new [ScheduleCreationParameterResponse].
  /// [dailyRecurrence] If the schedule will occur once each day of the week, specify the daily recurrence.
  /// [hourlyRecurrence] If the schedule will occur multiple times a day, specify the hourly recurrence.
  /// [location] The location of the new virtual machine or environment
  /// [name] The name of the virtual machine or environment
  /// [notificationSettings] Notification settings.
  /// [status] The status of the schedule (i.e. Enabled, Disabled)
  /// [tags] The tags of the resource.
  /// [targetResourceId] The resource ID to which the schedule belongs
  /// [taskType] The task type of the schedule (e.g. LabVmsShutdownTask, LabVmAutoStart).
  /// [timeZoneId] The time zone ID (e.g. China Standard Time, Greenland Standard Time, Pacific Standard time, etc.). The possible values for this property can be found in `IReadOnlyCollection&lt;string&gt; TimeZoneConverter.TZConvert.KnownWindowsTimeZoneIds` (https://github.com/mattjohnsonpint/TimeZoneConverter/blob/main/README.md)
  /// [weeklyRecurrence] If the schedule will occur only some days of the week, specify the weekly recurrence.
  new({
    this.dailyRecurrence,
    this.hourlyRecurrence,
    required this.location,
    this.name,
    this.notificationSettings,
    pulumi.Input<String?>? status,
    this.tags,
    this.targetResourceId,
    this.taskType,
    this.timeZoneId,
    this.weeklyRecurrence,
  }) : status = status ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            DayDetailsResponse,
            Map<String, dynamic>
          >(dailyRecurrence, (value) => value.toMap()),
      'hourlyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            HourDetailsResponse,
            Map<String, dynamic>
          >(hourlyRecurrence, (value) => value.toMap()),
      'location': location,
      'name': ?name,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingsResponse,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'targetResourceId': ?targetResourceId,
      'taskType': ?taskType,
      'timeZoneId': ?timeZoneId,
      'weeklyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            WeekDetailsResponse,
            Map<String, dynamic>
          >(weeklyRecurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyRecurrence: pulumi.decodeOptionalObjectInput(
        map['dailyRecurrence'],
        DayDetailsResponse.fromMap,
      ),
      hourlyRecurrence: pulumi.decodeOptionalObjectInput(
        map['hourlyRecurrence'],
        HourDetailsResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationSettings: pulumi.decodeOptionalObjectInput(
        map['notificationSettings'],
        NotificationSettingsResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      taskType: pulumi.decodeOptionalInput(
        map['taskType'],
        pulumi.decodeString,
      ),
      timeZoneId: pulumi.decodeOptionalInput(
        map['timeZoneId'],
        pulumi.decodeString,
      ),
      weeklyRecurrence: pulumi.decodeOptionalObjectInput(
        map['weeklyRecurrence'],
        WeekDetailsResponse.fromMap,
      ),
    );
  }
}
