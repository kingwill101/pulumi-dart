// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_weekly_cycle_day_of_week_day_compute_beta.dart';

class const ResourcePolicyWeeklyCycleDayOfWeekComputeBeta({
  /// Defines a schedule that runs on specific days of the week. Specify one or more days. The following options are available: MONDAY, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY.
  final pulumi.Input<ResourcePolicyWeeklyCycleDayOfWeekDayComputeBeta?>? day,

  /// Time within the window to start the operations. It must be in format "HH:MM", where HH : [00-23] and MM : [00-00] GMT.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyWeeklyCycleDayOfWeekDayComputeBeta,
            String
          >(day, (value) => value.wireValue),
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeEnumOptionalInput(
        map['day'],
        ResourcePolicyWeeklyCycleDayOfWeekDayComputeBeta.fromValue,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
