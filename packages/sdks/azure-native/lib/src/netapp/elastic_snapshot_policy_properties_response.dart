// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_snapshot_policy_daily_schedule_response.dart';
import 'elastic_snapshot_policy_hourly_schedule_response.dart';
import 'elastic_snapshot_policy_monthly_schedule_response.dart';
import 'elastic_snapshot_policy_weekly_schedule_response.dart';

/// Elastic Snapshot policy properties
class const ElasticSnapshotPolicyPropertiesResponse({
  /// Schedule for daily snapshots
  final pulumi.Input<ElasticSnapshotPolicyDailyScheduleResponse?>?
  dailySchedule,

  /// Schedule for hourly snapshots
  final pulumi.Input<ElasticSnapshotPolicyHourlyScheduleResponse?>?
  hourlySchedule,

  /// Schedule for monthly snapshots
  final pulumi.Input<ElasticSnapshotPolicyMonthlyScheduleResponse?>?
  monthlySchedule,

  /// Configures if the snapshot policy is enabled on the volumes connected to the policy.
  final pulumi.Input<String?>? policyStatus,

  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,

  /// Schedule for weekly snapshots
  final pulumi.Input<ElasticSnapshotPolicyWeeklyScheduleResponse?>?
  weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyDailyScheduleResponse,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyHourlyScheduleResponse,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyMonthlyScheduleResponse,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'policyStatus': ?policyStatus,
      'provisioningState': provisioningState,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSnapshotPolicyWeeklyScheduleResponse,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        ElasticSnapshotPolicyDailyScheduleResponse.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        ElasticSnapshotPolicyHourlyScheduleResponse.fromMap,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        ElasticSnapshotPolicyMonthlyScheduleResponse.fromMap,
      ),
      policyStatus: pulumi.decodeOptionalInput(
        map['policyStatus'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        ElasticSnapshotPolicyWeeklyScheduleResponse.fromMap,
      ),
    );
  }
}
