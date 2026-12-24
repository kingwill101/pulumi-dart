// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_retention_schedule_response.dart';
import 'monthly_retention_schedule_response.dart';
import 'weekly_retention_schedule_response.dart';
import 'yearly_retention_schedule_response.dart';

/// Long term retention policy.
class const LongTermRetentionPolicyResponse({
  /// Daily retention schedule of the protection policy.
  final pulumi.Input<DailyRetentionScheduleResponse?>? dailySchedule,

  /// Monthly retention schedule of the protection policy.
  final pulumi.Input<MonthlyRetentionScheduleResponse?>? monthlySchedule,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'LongTermRetentionPolicy'.
  required final pulumi.Input<String> retentionPolicyType,

  /// Weekly retention schedule of the protection policy.
  final pulumi.Input<WeeklyRetentionScheduleResponse?>? weeklySchedule,

  /// Yearly retention schedule of the protection policy.
  final pulumi.Input<YearlyRetentionScheduleResponse?>? yearlySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            DailyRetentionScheduleResponse,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            MonthlyRetentionScheduleResponse,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'retentionPolicyType': retentionPolicyType,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyRetentionScheduleResponse,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
      'yearlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            YearlyRetentionScheduleResponse,
            Map<String, dynamic>
          >(yearlySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        DailyRetentionScheduleResponse.fromMap,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        MonthlyRetentionScheduleResponse.fromMap,
      ),
      retentionPolicyType: pulumi.decodeInput(
        map['retentionPolicyType'],
        pulumi.decodeString,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        WeeklyRetentionScheduleResponse.fromMap,
      ),
      yearlySchedule: pulumi.decodeOptionalObjectInput(
        map['yearlySchedule'],
        YearlyRetentionScheduleResponse.fromMap,
      ),
    );
  }
}
