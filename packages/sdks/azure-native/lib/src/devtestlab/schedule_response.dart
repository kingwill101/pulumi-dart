// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_details_response.dart';
import 'hour_details_response.dart';
import 'notification_settings_response.dart';
import 'system_data_response.dart';
import 'week_details_response.dart';

/// A schedule.
class ScheduleResponse {
  /// The creation date of the schedule.
  final pulumi.Input<String> createdDate;

  /// If the schedule will occur once each day of the week, specify the daily recurrence.
  final pulumi.Input<DayDetailsResponse?>? dailyRecurrence;

  /// If the schedule will occur multiple times a day, specify the hourly recurrence.
  final pulumi.Input<HourDetailsResponse?>? hourlyRecurrence;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final pulumi.Input<String> id;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The name of the resource
  final pulumi.Input<String> name;

  /// Notification settings.
  final pulumi.Input<NotificationSettingsResponse?>? notificationSettings;

  /// The provisioning status of the resource.
  final pulumi.Input<String> provisioningState;

  /// The status of the schedule (i.e. Enabled, Disabled)
  final pulumi.Input<String?>? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final pulumi.Input<SystemDataResponse> systemData;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The resource ID to which the schedule belongs
  final pulumi.Input<String?>? targetResourceId;

  /// The task type of the schedule (e.g. LabVmsShutdownTask, LabVmAutoStart).
  final pulumi.Input<String?>? taskType;

  /// The time zone ID (e.g. China Standard Time, Greenland Standard Time, Pacific Standard time, etc.). The possible values for this property can be found in `IReadOnlyCollection&lt;string&gt; TimeZoneConverter.TZConvert.KnownWindowsTimeZoneIds` (https://github.com/mattjohnsonpint/TimeZoneConverter/blob/main/README.md)
  final pulumi.Input<String?>? timeZoneId;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final pulumi.Input<String> type;

  /// The unique immutable identifier of a resource (Guid).
  final pulumi.Input<String> uniqueIdentifier;

  /// If the schedule will occur only some days of the week, specify the weekly recurrence.
  final pulumi.Input<WeekDetailsResponse?>? weeklyRecurrence;

  /// Creates a new [ScheduleResponse].
  /// [createdDate] The creation date of the schedule.
  /// [dailyRecurrence] If the schedule will occur once each day of the week, specify the daily recurrence.
  /// [hourlyRecurrence] If the schedule will occur multiple times a day, specify the hourly recurrence.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [notificationSettings] Notification settings.
  /// [provisioningState] The provisioning status of the resource.
  /// [status] The status of the schedule (i.e. Enabled, Disabled)
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [targetResourceId] The resource ID to which the schedule belongs
  /// [taskType] The task type of the schedule (e.g. LabVmsShutdownTask, LabVmAutoStart).
  /// [timeZoneId] The time zone ID (e.g. China Standard Time, Greenland Standard Time, Pacific Standard time, etc.). The possible values for this property can be found in `IReadOnlyCollection&lt;string&gt; TimeZoneConverter.TZConvert.KnownWindowsTimeZoneIds` (https://github.com/mattjohnsonpint/TimeZoneConverter/blob/main/README.md)
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [uniqueIdentifier] The unique immutable identifier of a resource (Guid).
  /// [weeklyRecurrence] If the schedule will occur only some days of the week, specify the weekly recurrence.
  new({
    required this.createdDate,
    this.dailyRecurrence,
    this.hourlyRecurrence,
    required this.id,
    this.location,
    required this.name,
    this.notificationSettings,
    required this.provisioningState,
    pulumi.Input<String?>? status,
    required this.systemData,
    this.tags,
    this.targetResourceId,
    this.taskType,
    this.timeZoneId,
    required this.type,
    required this.uniqueIdentifier,
    this.weeklyRecurrence,
  }) : status = status ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': createdDate,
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
      'id': id,
      'location': ?location,
      'name': name,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingsResponse,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'status': ?status,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'targetResourceId': ?targetResourceId,
      'taskType': ?taskType,
      'timeZoneId': ?timeZoneId,
      'type': type,
      'uniqueIdentifier': uniqueIdentifier,
      'weeklyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            WeekDetailsResponse,
            Map<String, dynamic>
          >(weeklyRecurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeInput(map['createdDate'], pulumi.decodeString),
      dailyRecurrence: pulumi.decodeOptionalObjectInput(
        map['dailyRecurrence'],
        DayDetailsResponse.fromMap,
      ),
      hourlyRecurrence: pulumi.decodeOptionalObjectInput(
        map['hourlyRecurrence'],
        HourDetailsResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notificationSettings: pulumi.decodeOptionalObjectInput(
        map['notificationSettings'],
        NotificationSettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeInput(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
      weeklyRecurrence: pulumi.decodeOptionalObjectInput(
        map['weeklyRecurrence'],
        WeekDetailsResponse.fromMap,
      ),
    );
  }
}
