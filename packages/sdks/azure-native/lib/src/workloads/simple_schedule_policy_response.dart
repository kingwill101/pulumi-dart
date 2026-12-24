// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hourly_schedule_response.dart';

/// Simple policy schedule.
class const SimpleSchedulePolicyResponse({
  /// Hourly Schedule of this Policy
  final pulumi.Input<HourlyScheduleResponse?>? hourlySchedule,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'SimpleSchedulePolicy'.
  required final pulumi.Input<String> schedulePolicyType,

  /// List of days of week this schedule has to be run.
  final pulumi.Input<List<String>?>? scheduleRunDays,

  /// Frequency of the schedule operation of this policy.
  final pulumi.Input<String?>? scheduleRunFrequency,

  /// List of times of day this schedule has to be run.
  final pulumi.Input<List<String>?>? scheduleRunTimes,

  /// At every number weeks this schedule has to be run.
  final pulumi.Input<int?>? scheduleWeeklyFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hourlySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            HourlyScheduleResponse,
            Map<String, dynamic>
          >(hourlySchedule, (value) => value.toMap()),
      'schedulePolicyType': schedulePolicyType,
      'scheduleRunDays': ?scheduleRunDays,
      'scheduleRunFrequency': ?scheduleRunFrequency,
      'scheduleRunTimes': ?scheduleRunTimes,
      'scheduleWeeklyFrequency': ?scheduleWeeklyFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hourlySchedule: pulumi.decodeOptionalObjectInput(
        map['hourlySchedule'],
        HourlyScheduleResponse.fromMap,
      ),
      schedulePolicyType: pulumi.decodeInput(
        map['schedulePolicyType'],
        pulumi.decodeString,
      ),
      scheduleRunDays: pulumi.decodeOptionalInput(
        map['scheduleRunDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduleRunFrequency: pulumi.decodeOptionalInput(
        map['scheduleRunFrequency'],
        pulumi.decodeString,
      ),
      scheduleRunTimes: pulumi.decodeOptionalInput(
        map['scheduleRunTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduleWeeklyFrequency: pulumi.decodeOptionalInput(
        map['scheduleWeeklyFrequency'],
        pulumi.decodeInt,
      ),
    );
  }
}
