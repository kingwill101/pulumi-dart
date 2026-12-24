// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_policy_daily_schedule.dart';
import 'get_snapshot_policy_hourly_schedule.dart';
import 'get_snapshot_policy_monthly_schedule.dart';
import 'get_snapshot_policy_weekly_schedule.dart';

/// Result data returned by getSnapshotPolicy.
class const GetSnapshotPolicyResult({
  /// The name of the NetApp Account in which the NetApp Snapshot Policy was created.
  final String? accountName,

  /// Daily snapshot schedule.
  final List<GetSnapshotPolicyDailySchedule>? dailySchedules,

  /// Defines that the NetApp Snapshot Policy is enabled or not.
  final bool? enabled,

  /// Hourly snapshot schedule.
  final List<GetSnapshotPolicyHourlySchedule>? hourlySchedules,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies the supported Azure location where the resource exists.
  final String? location,

  /// List of the days of the month when the snapshots will be created.
  final List<GetSnapshotPolicyMonthlySchedule>? monthlySchedules,

  /// The name of the NetApp Snapshot Policy.
  final String? name,

  /// The name of the resource group where the NetApp Snapshot Policy should be created.
  final String? resourceGroupName,
  final Map<String, String>? tags,

  /// Weekly snapshot schedule.
  final List<GetSnapshotPolicyWeeklySchedule>? weeklySchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'dailySchedules': ?switch (dailySchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotPolicyDailySchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enabled': ?enabled,
      'hourlySchedules': ?switch (hourlySchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotPolicyHourlySchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'monthlySchedules': ?switch (monthlySchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotPolicyMonthlySchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'weeklySchedules': ?switch (weeklySchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotPolicyWeeklySchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      dailySchedules: pulumi.decodeOptional(
        map['dailySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotPolicyDailySchedule.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      hourlySchedules: pulumi.decodeOptional(
        map['hourlySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotPolicyHourlySchedule.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      monthlySchedules: pulumi.decodeOptional(
        map['monthlySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotPolicyMonthlySchedule.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      weeklySchedules: pulumi.decodeOptional(
        map['weeklySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotPolicyWeeklySchedule.fromMap,
        ),
      ),
    );
  }
}
