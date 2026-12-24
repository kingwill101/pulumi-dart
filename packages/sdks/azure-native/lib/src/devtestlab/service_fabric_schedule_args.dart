// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_details.dart';
import 'hour_details.dart';
import 'notification_settings.dart';
import 'week_details.dart';

/// {@template pulumi_devtestlab_service_fabric_schedule_args_doc}
/// The set of arguments for ServiceFabricSchedule.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_service_fabric_schedule_args_doc}
class ServiceFabricScheduleArgs {
  /// If the schedule will occur once each day of the week, specify the daily recurrence.
  final pulumi.Input<DayDetails?>? dailyRecurrence;

  /// If the schedule will occur multiple times a day, specify the hourly recurrence.
  final pulumi.Input<HourDetails?>? hourlyRecurrence;

  /// labs
  final pulumi.Input<String> labName;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The name of the Schedule
  final pulumi.Input<String?>? name;

  /// Notification settings.
  final pulumi.Input<NotificationSettings?>? notificationSettings;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// servicefabrics
  final pulumi.Input<String> serviceFabricName;

  /// The status of the schedule (i.e. Enabled, Disabled)
  final pulumi.Input<dynamic>? status;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The resource ID to which the schedule belongs
  final pulumi.Input<String?>? targetResourceId;

  /// The task type of the schedule (e.g. LabVmsShutdownTask, LabVmAutoStart).
  final pulumi.Input<String?>? taskType;

  /// The time zone ID (e.g. China Standard Time, Greenland Standard Time, Pacific Standard time, etc.). The possible values for this property can be found in `IReadOnlyCollection&lt;string&gt; TimeZoneConverter.TZConvert.KnownWindowsTimeZoneIds` (https://github.com/mattjohnsonpint/TimeZoneConverter/blob/main/README.md)
  final pulumi.Input<String?>? timeZoneId;

  /// users
  final pulumi.Input<String> userName;

  /// If the schedule will occur only some days of the week, specify the weekly recurrence.
  final pulumi.Input<WeekDetails?>? weeklyRecurrence;

  /// Creates a new [ServiceFabricScheduleArgs].
  /// [dailyRecurrence] If the schedule will occur once each day of the week, specify the daily recurrence.
  /// [hourlyRecurrence] If the schedule will occur multiple times a day, specify the hourly recurrence.
  /// [labName] labs
  /// [location] The geo-location where the resource lives
  /// [name] The name of the Schedule
  /// [notificationSettings] Notification settings.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [serviceFabricName] servicefabrics
  /// [status] The status of the schedule (i.e. Enabled, Disabled)
  /// [tags] Resource tags.
  /// [targetResourceId] The resource ID to which the schedule belongs
  /// [taskType] The task type of the schedule (e.g. LabVmsShutdownTask, LabVmAutoStart).
  /// [timeZoneId] The time zone ID (e.g. China Standard Time, Greenland Standard Time, Pacific Standard time, etc.). The possible values for this property can be found in `IReadOnlyCollection&lt;string&gt; TimeZoneConverter.TZConvert.KnownWindowsTimeZoneIds` (https://github.com/mattjohnsonpint/TimeZoneConverter/blob/main/README.md)
  /// [userName] users
  /// [weeklyRecurrence] If the schedule will occur only some days of the week, specify the weekly recurrence.
  new({
    this.dailyRecurrence,
    this.hourlyRecurrence,
    required this.labName,
    this.location,
    this.name,
    this.notificationSettings,
    required this.resourceGroupName,
    required this.serviceFabricName,
    pulumi.Input<dynamic>? status,
    this.tags,
    this.targetResourceId,
    this.taskType,
    this.timeZoneId,
    required this.userName,
    this.weeklyRecurrence,
  }) : status = status ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<DayDetails, Map<String, dynamic>>(
            dailyRecurrence,
            (value) => value.toMap(),
          ),
      'hourlyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            HourDetails,
            Map<String, dynamic>
          >(hourlyRecurrence, (value) => value.toMap()),
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceFabricName': serviceFabricName,
      'status': ?status,
      'tags': ?tags,
      'targetResourceId': ?targetResourceId,
      'taskType': ?taskType,
      'timeZoneId': ?timeZoneId,
      'userName': userName,
      'weeklyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            WeekDetails,
            Map<String, dynamic>
          >(weeklyRecurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyRecurrence: pulumi.decodeOptionalObjectInput(
        map['dailyRecurrence'],
        DayDetails.fromMap,
      ),
      hourlyRecurrence: pulumi.decodeOptionalObjectInput(
        map['hourlyRecurrence'],
        HourDetails.fromMap,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationSettings: pulumi.decodeOptionalObjectInput(
        map['notificationSettings'],
        NotificationSettings.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceFabricName: pulumi.decodeInput(
        map['serviceFabricName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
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
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
      weeklyRecurrence: pulumi.decodeOptionalObjectInput(
        map['weeklyRecurrence'],
        WeekDetails.fromMap,
      ),
    );
  }
}
