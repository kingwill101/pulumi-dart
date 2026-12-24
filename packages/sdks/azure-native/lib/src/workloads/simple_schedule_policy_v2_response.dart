// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_schedule_response.dart';
import 'hourly_schedule_response.dart';
import 'weekly_schedule_response.dart';

/// The V2 policy schedule for IaaS that supports hourly backups.
class const SimpleSchedulePolicyV2Response({
  /// Daily schedule of this policy
  final pulumi.Input<DailyScheduleResponse?>? dailySchedule,

  /// hourly schedule of this policy
  final pulumi.Input<HourlyScheduleResponse?>? hourlySchedule,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'SimpleSchedulePolicyV2'.
  required final pulumi.Input<String> schedulePolicyType,

  /// Frequency of the schedule operation of this policy.
  final pulumi.Input<String?>? scheduleRunFrequency,

  /// Weekly schedule of this policy
  final pulumi.Input<WeeklyScheduleResponse?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            DailyScheduleResponse,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            HourlyScheduleResponse,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'schedulePolicyType': schedulePolicyType,
      'scheduleRunFrequency': ?scheduleRunFrequency,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyScheduleResponse,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        DailyScheduleResponse.fromMap,
      ),
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        HourlyScheduleResponse.fromMap,
      ),
      schedulePolicyType: pulumi.decodeInput(
        map['schedulePolicyType'],
        pulumi.decodeString,
      ),
      scheduleRunFrequency: pulumi.decodeOptionalInput(
        map['scheduleRunFrequency'],
        pulumi.decodeString,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        WeeklyScheduleResponse.fromMap,
      ),
    );
  }
}
