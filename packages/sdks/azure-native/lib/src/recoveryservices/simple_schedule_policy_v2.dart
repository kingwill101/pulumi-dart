// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_schedule.dart';
import 'hourly_schedule.dart';
import 'weekly_schedule.dart';

/// The V2 policy schedule for IaaS that supports hourly backups.
class const SimpleSchedulePolicyV2({
  /// Daily schedule of this policy
  final pulumi.Input<DailySchedule?>? dailySchedule,

  /// hourly schedule of this policy
  final pulumi.Input<HourlySchedule?>? hourlySchedule,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'SimpleSchedulePolicyV2'.
  required final pulumi.Input<String> schedulePolicyType,

  /// Frequency of the schedule operation of this policy.
  final pulumi.Input<dynamic>? scheduleRunFrequency,

  /// Weekly schedule of this policy
  final pulumi.Input<WeeklySchedule?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            DailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            HourlySchedule,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'schedulePolicyType': schedulePolicyType,
      'scheduleRunFrequency': ?scheduleRunFrequency,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        DailySchedule.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        HourlySchedule.fromMap,
      ),
      schedulePolicyType: pulumi.decodeInput(
        map['schedulePolicyType'],
        pulumi.decodeString,
      ),
      scheduleRunFrequency: pulumi.decodeOptionalInput(
        map['scheduleRunFrequency'],
        (value) => value,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        WeeklySchedule.fromMap,
      ),
    );
  }
}
