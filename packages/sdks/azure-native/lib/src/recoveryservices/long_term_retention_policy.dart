// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_retention_schedule.dart';
import 'monthly_retention_schedule.dart';
import 'weekly_retention_schedule.dart';
import 'yearly_retention_schedule.dart';

/// Long term retention policy.
class const LongTermRetentionPolicy({
  /// Daily retention schedule of the protection policy.
  final pulumi.Input<DailyRetentionSchedule?>? dailySchedule,

  /// Monthly retention schedule of the protection policy.
  final pulumi.Input<MonthlyRetentionSchedule?>? monthlySchedule,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'LongTermRetentionPolicy'.
  required final pulumi.Input<String> retentionPolicyType,

  /// Weekly retention schedule of the protection policy.
  final pulumi.Input<WeeklyRetentionSchedule?>? weeklySchedule,

  /// Yearly retention schedule of the protection policy.
  final pulumi.Input<YearlyRetentionSchedule?>? yearlySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            DailyRetentionSchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'monthlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            MonthlyRetentionSchedule,
            Map<String, dynamic>
          >(monthlySchedule, (value) => value.toMap()),
      'retentionPolicyType': retentionPolicyType,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyRetentionSchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
      'yearlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            YearlyRetentionSchedule,
            Map<String, dynamic>
          >(yearlySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        DailyRetentionSchedule.fromMap,
      ),
      monthlySchedule: pulumi.decodeOptionalObjectInput(
        map['monthlySchedule'],
        MonthlyRetentionSchedule.fromMap,
      ),
      retentionPolicyType: pulumi.decodeInput(
        map['retentionPolicyType'],
        pulumi.decodeString,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        WeeklyRetentionSchedule.fromMap,
      ),
      yearlySchedule: pulumi.decodeOptionalObjectInput(
        map['yearlySchedule'],
        YearlyRetentionSchedule.fromMap,
      ),
    );
  }
}
