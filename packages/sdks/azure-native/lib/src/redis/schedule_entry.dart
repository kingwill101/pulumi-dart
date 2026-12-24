// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';

/// Patch schedule entry for a Premium Redis Cache.
class const ScheduleEntry({
  /// Day of the week when a cache can be patched.
  required final pulumi.Input<DayOfWeek> dayOfWeek,

  /// ISO8601 timespan specifying how much time cache patching can take.
  final pulumi.Input<String?>? maintenanceWindow,

  /// Start hour after which cache patching can start.
  required final pulumi.Input<int> startHourUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': pulumi.Input.mapInputValue<DayOfWeek, String>(
        dayOfWeek,
        (value) => value.wireValue,
      ),
      'maintenanceWindow': ?maintenanceWindow,
      'startHourUtc': startHourUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumInput(map['dayOfWeek'], DayOfWeek.fromValue),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      startHourUtc: pulumi.decodeInput(map['startHourUtc'], pulumi.decodeInt),
    );
  }
}
