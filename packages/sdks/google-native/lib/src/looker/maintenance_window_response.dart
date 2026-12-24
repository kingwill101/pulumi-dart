// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_of_day_response.dart';

/// Specifies the recurring maintenance window.
class const MaintenanceWindowResponse({
  /// Day of the week for this MaintenanceWindow (in UTC).
  required final pulumi.Input<String> dayOfWeek,

  /// Time in UTC when the period starts. Maintenance will be scheduled within 60 minutes.
  required final pulumi.Input<TimeOfDayResponse> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'startTime':
          pulumi.Input.mapInputValue<TimeOfDayResponse, Map<String, dynamic>>(
            startTime,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        TimeOfDayResponse.fromMap,
      ),
    );
  }
}
