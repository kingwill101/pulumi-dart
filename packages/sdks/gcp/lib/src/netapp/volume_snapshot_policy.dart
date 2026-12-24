// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_snapshot_policy_daily_schedule.dart';
import 'volume_snapshot_policy_hourly_schedule.dart';
import 'volume_snapshot_policy_monthly_schedule.dart';
import 'volume_snapshot_policy_weekly_schedule.dart';

class const VolumeSnapshotPolicy({
  /// Daily schedule policy.
  /// Structure is documented below.
  final pulumi.Input<VolumeSnapshotPolicyDailySchedule?>? dailySchedule,

  /// Enables automated snapshot creation according to defined schedule. Default is false.
  /// To disable automatic snapshot creation you have to remove the whole snapshotPolicy block.
  final pulumi.Input<bool?>? enabled,

  /// Hourly schedule policy.
  /// Structure is documented below.
  final pulumi.Input<VolumeSnapshotPolicyHourlySchedule?>? hourlySchedule,

  /// Monthly schedule policy.
  /// Structure is documented below.
  final pulumi.Input<VolumeSnapshotPolicyMonthlySchedule?>? monthlySchedule,

  /// Weekly schedule policy.
  /// Structure is documented below.
  final pulumi.Input<VolumeSnapshotPolicyWeeklySchedule?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPolicyDailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'enabled': ?enabled,
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPolicyHourlySchedule,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPolicyMonthlySchedule,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPolicyWeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        VolumeSnapshotPolicyDailySchedule.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        VolumeSnapshotPolicyHourlySchedule.fromMap,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        VolumeSnapshotPolicyMonthlySchedule.fromMap,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        VolumeSnapshotPolicyWeeklySchedule.fromMap,
      ),
    );
  }
}
