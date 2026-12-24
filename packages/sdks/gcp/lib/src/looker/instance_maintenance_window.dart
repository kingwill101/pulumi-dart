// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_window_start_time.dart';

class const InstanceMaintenanceWindow({
  /// Required. Day of the week for this MaintenanceWindow (in UTC).
  /// - MONDAY: Monday
  /// - TUESDAY: Tuesday
  /// - WEDNESDAY: Wednesday
  /// - THURSDAY: Thursday
  /// - FRIDAY: Friday
  /// - SATURDAY: Saturday
  /// - SUNDAY: Sunday
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  required final pulumi.Input<String> dayOfWeek,

  /// Required. Start time of the window in UTC time.
  /// Structure is documented below.
  required final pulumi.Input<InstanceMaintenanceWindowStartTime> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'startTime':
          pulumi.Input.mapInputValue<
            InstanceMaintenanceWindowStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        InstanceMaintenanceWindowStartTime.fromMap,
      ),
    );
  }
}
