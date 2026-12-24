// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_maintenance_policy_weekly_maintenance_window_start_time.dart';

class const GetInstanceMaintenancePolicyWeeklyMaintenanceWindow({
  /// Required. The day of week that maintenance updates occur.
  ///
  /// - DAY_OF_WEEK_UNSPECIFIED: The day of the week is unspecified.
  /// - MONDAY: Monday
  /// - TUESDAY: Tuesday
  /// - WEDNESDAY: Wednesday
  /// - THURSDAY: Thursday
  /// - FRIDAY: Friday
  /// - SATURDAY: Saturday
  /// - SUNDAY: Sunday Possible values: ["DAY_OF_WEEK_UNSPECIFIED", "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"]
  required final pulumi.Input<String> day,

  /// Output only. Duration of the maintenance window.
  /// The current window is fixed at 1 hour.
  /// A duration in seconds with up to nine fractional digits,
  /// terminated by 's'. Example: "3.5s".
  required final pulumi.Input<String> duration,

  /// Required. Start time of the window in UTC time.
  required final pulumi.Input<
    List<GetInstanceMaintenancePolicyWeeklyMaintenanceWindowStartTime>
  >
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'duration': duration,
      'startTimes':
          pulumi.Input.mapInputValue<
            List<GetInstanceMaintenancePolicyWeeklyMaintenanceWindowStartTime>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceMaintenancePolicyWeeklyMaintenanceWindowStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenancePolicyWeeklyMaintenanceWindowStartTime.fromMap,
        ),
      ),
    );
  }
}
