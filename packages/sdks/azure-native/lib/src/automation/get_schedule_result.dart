// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_schedule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSchedule.
class const GetScheduleResult({
  /// Gets or sets the advanced schedule.
  final AdvancedScheduleResponse? advancedSchedule,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets or sets the end time of the schedule.
  final String? expiryTime,

  /// Gets or sets the expiry time's offset in minutes.
  final double? expiryTimeOffsetMinutes,

  /// Gets or sets the frequency of the schedule.
  final String? frequency,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the interval of the schedule.
  final dynamic interval,

  /// Gets or sets a value indicating whether this schedule is enabled.
  final bool? isEnabled,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// Gets or sets the next run time of the schedule.
  final String? nextRun,

  /// Gets or sets the next run time's offset in minutes.
  final double? nextRunOffsetMinutes,

  /// Gets or sets the start time of the schedule.
  final String? startTime,

  /// Gets the start time's offset in minutes.
  final double? startTimeOffsetMinutes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Gets or sets the time zone of the schedule.
  final String? timeZone,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSchedule': ?advancedSchedule?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'description': ?description,
      'expiryTime': ?expiryTime,
      'expiryTimeOffsetMinutes': ?expiryTimeOffsetMinutes,
      'frequency': ?frequency,
      'id': ?id,
      'interval': ?interval,
      'isEnabled': ?isEnabled,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'nextRun': ?nextRun,
      'nextRunOffsetMinutes': ?nextRunOffsetMinutes,
      'startTime': ?startTime,
      'startTimeOffsetMinutes': ?startTimeOffsetMinutes,
      'systemData': ?systemData?.toMap(),
      'timeZone': ?timeZone,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSchedule: pulumi.decodeNullableObject(
        map['advancedSchedule'],
        AdvancedScheduleResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expiryTime: pulumi.decodeOptional(map['expiryTime'], pulumi.decodeString),
      expiryTimeOffsetMinutes: pulumi.decodeOptional(
        map['expiryTimeOffsetMinutes'],
        pulumi.decodeNumber,
      ),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], (value) => value),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextRun: pulumi.decodeOptional(map['nextRun'], pulumi.decodeString),
      nextRunOffsetMinutes: pulumi.decodeOptional(
        map['nextRunOffsetMinutes'],
        pulumi.decodeNumber,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      startTimeOffsetMinutes: pulumi.decodeOptional(
        map['startTimeOffsetMinutes'],
        pulumi.decodeNumber,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
