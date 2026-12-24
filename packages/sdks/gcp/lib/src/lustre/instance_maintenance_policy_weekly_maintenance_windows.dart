// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy_weekly_maintenance_windows_start_time.dart';

class const InstanceMaintenancePolicyWeeklyMaintenanceWindows({
  /// Possible values:
  /// MONDAY
  /// TUESDAY
  /// WEDNESDAY
  /// THURSDAY
  /// FRIDAY
  /// SATURDAY
  /// SUNDAY
  required final pulumi.Input<String> dayOfWeek,

  /// Represents a time of day. The date and time zone are either not significant
  /// or are specified elsewhere. An API may choose to allow leap seconds. Related
  /// types are google.type.Date and `google.protobuf.Timestamp`.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceMaintenancePolicyWeeklyMaintenanceWindowsStartTime
  >
  startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'startTime':
          pulumi.Input.mapInputValue<
            InstanceMaintenancePolicyWeeklyMaintenanceWindowsStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        InstanceMaintenancePolicyWeeklyMaintenanceWindowsStartTime.fromMap,
      ),
    );
  }
}
