// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_schedule.dart';
import 'hourly_schedule.dart';
import 'monthly_schedule.dart';
import 'weekly_schedule.dart';

/// {@template pulumi_netapp_snapshot_policy_args_doc}
/// The set of arguments for SnapshotPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_snapshot_policy_args_doc}
class const SnapshotPolicyArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// Schedule for daily snapshots
  final pulumi.Input<DailySchedule?>? dailySchedule,

  /// The property to decide policy is enabled or not
  final pulumi.Input<bool?>? enabled,

  /// Schedule for hourly snapshots
  final pulumi.Input<HourlySchedule?>? hourlySchedule,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Schedule for monthly snapshots
  final pulumi.Input<MonthlySchedule?>? monthlySchedule,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the snapshot policy
  final pulumi.Input<String?>? snapshotPolicyName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Schedule for weekly snapshots
  final pulumi.Input<WeeklySchedule?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            DailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'enabled': ?enabled,
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            HourlySchedule,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'location': ?location,
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            MonthlySchedule,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'snapshotPolicyName': ?snapshotPolicyName,
      'tags': ?tags,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        DailySchedule.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        HourlySchedule.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        MonthlySchedule.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      snapshotPolicyName: pulumi.decodeOptionalInput(
        map['snapshotPolicyName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        WeeklySchedule.fromMap,
      ),
    );
  }
}
