// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_day_of_week.dart';
import 'time_of_day.dart';

/// Specifies the recurring maintenance window.
class const MaintenanceWindow({
  /// Day of the week for this MaintenanceWindow (in UTC).
  required final pulumi.Input<MaintenanceWindowDayOfWeek> dayOfWeek,

  /// Time in UTC when the period starts. Maintenance will be scheduled within 60 minutes.
  required final pulumi.Input<TimeOfDay> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          pulumi.Input.mapInputValue<MaintenanceWindowDayOfWeek, String>(
            dayOfWeek,
            (value) => value.wireValue,
          ),
      'startTime': pulumi.Input.mapInputValue<TimeOfDay, Map<String, dynamic>>(
        startTime,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumInput(
        map['dayOfWeek'],
        MaintenanceWindowDayOfWeek.fromValue,
      ),
      startTime: pulumi.decodeObjectInput(map['startTime'], TimeOfDay.fromMap),
    );
  }
}
