// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_of_day.dart';
import 'weekly_maintenance_window_day.dart';

/// Time window specified for weekly operations.
class const WeeklyMaintenanceWindow({
  /// Allows to define schedule that runs specified day of the week.
  required final pulumi.Input<WeeklyMaintenanceWindowDay> day,

  /// Duration of the time window.
  required final pulumi.Input<String> duration,

  /// Start time of the window in UTC.
  required final pulumi.Input<TimeOfDay> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': pulumi.Input.mapInputValue<WeeklyMaintenanceWindowDay, String>(
        day,
        (value) => value.wireValue,
      ),
      'duration': duration,
      'startTime': pulumi.Input.mapInputValue<TimeOfDay, Map<String, dynamic>>(
        startTime,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeEnumInput(
        map['day'],
        WeeklyMaintenanceWindowDay.fromValue,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(map['startTime'], TimeOfDay.fromMap),
    );
  }
}
