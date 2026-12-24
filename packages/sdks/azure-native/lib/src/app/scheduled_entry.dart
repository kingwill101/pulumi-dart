// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'week_day.dart';

/// Maintenance schedule entry for a managed environment.
class const ScheduledEntry({
  /// Length of maintenance window range from 8 to 24 hours.
  required final pulumi.Input<int> durationHours,

  /// Start hour after which managed environment maintenance can start from 0 to 23 hour.
  required final pulumi.Input<int> startHourUtc,

  /// Day of the week when a managed environment can be patched.
  required final pulumi.Input<WeekDay> weekDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationHours': durationHours,
      'startHourUtc': startHourUtc,
      'weekDay': pulumi.Input.mapInputValue<WeekDay, String>(
        weekDay,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationHours: pulumi.decodeInput(map['durationHours'], pulumi.decodeInt),
      startHourUtc: pulumi.decodeInput(map['startHourUtc'], pulumi.decodeInt),
      weekDay: pulumi.decodeEnumInput(map['weekDay'], WeekDay.fromValue),
    );
  }
}
