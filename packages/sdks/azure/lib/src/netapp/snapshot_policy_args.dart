// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_policy_daily_schedule.dart';
import 'snapshot_policy_hourly_schedule.dart';
import 'snapshot_policy_monthly_schedule.dart';
import 'snapshot_policy_weekly_schedule.dart';

/// {@template pulumi_netapp_snapshot_policy_snapshot_policy_args_doc}
/// The set of arguments for SnapshotPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_snapshot_policy_snapshot_policy_args_doc}
class const SnapshotPolicyArgs({
  /// The name of the NetApp Account in which the NetApp Snapshot Policy should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accountName,

  /// Sets a daily snapshot schedule. A `dailySchedule` block as defined below.
  final pulumi.Input<SnapshotPolicyDailySchedule?>? dailySchedule,

  /// Defines that the NetApp Snapshot Policy is enabled or not.
  required final pulumi.Input<bool> enabled,

  /// Sets an hourly snapshot schedule. A `hourlySchedule` block as defined below.
  final pulumi.Input<SnapshotPolicyHourlySchedule?>? hourlySchedule,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Sets a monthly snapshot schedule. A `monthlySchedule` block as defined below.
  final pulumi.Input<SnapshotPolicyMonthlySchedule?>? monthlySchedule,

  /// The name of the NetApp Snapshot Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group where the NetApp Snapshot Policy should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Sets a weekly snapshot schedule. A `weeklySchedule` block as defined below.
  final pulumi.Input<SnapshotPolicyWeeklySchedule?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotPolicyDailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'enabled': enabled,
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotPolicyHourlySchedule,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'location': ?location,
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotPolicyMonthlySchedule,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotPolicyWeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        SnapshotPolicyDailySchedule.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        SnapshotPolicyHourlySchedule.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        SnapshotPolicyMonthlySchedule.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        SnapshotPolicyWeeklySchedule.fromMap,
      ),
    );
  }
}
