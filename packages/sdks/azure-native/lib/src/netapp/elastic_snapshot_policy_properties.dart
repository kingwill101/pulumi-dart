// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_snapshot_policy_daily_schedule.dart';
import 'elastic_snapshot_policy_hourly_schedule.dart';
import 'elastic_snapshot_policy_monthly_schedule.dart';
import 'elastic_snapshot_policy_weekly_schedule.dart';

/// Elastic Snapshot policy properties
class const ElasticSnapshotPolicyProperties({
  /// Schedule for daily snapshots
  final pulumi.Input<ElasticSnapshotPolicyDailySchedule?>? dailySchedule,

  /// Schedule for hourly snapshots
  final pulumi.Input<ElasticSnapshotPolicyHourlySchedule?>? hourlySchedule,

  /// Schedule for monthly snapshots
  final pulumi.Input<ElasticSnapshotPolicyMonthlySchedule?>? monthlySchedule,

  /// Configures if the snapshot policy is enabled on the volumes connected to the policy.
  final pulumi.Input<dynamic>? policyStatus,

  /// Schedule for weekly snapshots
  final pulumi.Input<ElasticSnapshotPolicyWeeklySchedule?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyDailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyHourlySchedule,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyMonthlySchedule,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'policyStatus': ?policyStatus,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyWeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        ElasticSnapshotPolicyDailySchedule.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        ElasticSnapshotPolicyHourlySchedule.fromMap,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        ElasticSnapshotPolicyMonthlySchedule.fromMap,
      ),
      policyStatus: pulumi.decodeOptionalInput(
        map['policyStatus'],
        (value) => value,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        ElasticSnapshotPolicyWeeklySchedule.fromMap,
      ),
    );
  }
}
