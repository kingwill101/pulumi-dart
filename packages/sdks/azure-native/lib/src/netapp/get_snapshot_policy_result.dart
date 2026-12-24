// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_schedule_response.dart';
import 'hourly_schedule_response.dart';
import 'monthly_schedule_response.dart';
import 'system_data_response.dart';
import 'weekly_schedule_response.dart';

/// Result data returned by getSnapshotPolicy.
class const GetSnapshotPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Schedule for daily snapshots
  final DailyScheduleResponse? dailySchedule,

  /// The property to decide policy is enabled or not
  final bool? enabled,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Schedule for hourly snapshots
  final HourlyScheduleResponse? hourlySchedule,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Schedule for monthly snapshots
  final MonthlyScheduleResponse? monthlySchedule,

  /// The name of the resource
  final String? name,

  /// Azure lifecycle management
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Schedule for weekly snapshots
  final WeeklyScheduleResponse? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dailySchedule': ?dailySchedule?.toMap(),
      'enabled': ?enabled,
      'etag': ?etag,
      'hourlySchedule': ?hourlySchedule?.toMap(),
      'id': ?id,
      'location': ?location,
      'monthlySchedule': ?monthlySchedule?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'weeklySchedule': ?weeklySchedule?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dailySchedule: pulumi.decodeNullableObject(
        map['dailySchedule'],
        DailyScheduleResponse.fromMap,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hourlySchedule: pulumi.decodeNullableObject(
        map['hourlySchedule'],
        HourlyScheduleResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      monthlySchedule: pulumi.decodeNullableObject(
        map['monthlySchedule'],
        MonthlyScheduleResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      weeklySchedule: pulumi.decodeNullableObject(
        map['weeklySchedule'],
        WeeklyScheduleResponse.fromMap,
      ),
    );
  }
}
