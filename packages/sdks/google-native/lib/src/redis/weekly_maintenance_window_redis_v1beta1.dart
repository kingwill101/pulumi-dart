// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_of_day_redis_v1beta1.dart';
import 'weekly_maintenance_window_day_redis_v1beta1.dart';

/// Time window in which disruptive maintenance updates occur. Non-disruptive updates can occur inside or outside this window.
class const WeeklyMaintenanceWindowRedisV1beta1({
  /// The day of week that maintenance updates occur.
  required final pulumi.Input<WeeklyMaintenanceWindowDayRedisV1beta1> day,

  /// Start time of the window in UTC time.
  required final pulumi.Input<TimeOfDayRedisV1beta1> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day':
          pulumi.Input.mapInputValue<
            WeeklyMaintenanceWindowDayRedisV1beta1,
            String
          >(day, (value) => value.wireValue),
      'startTime':
          pulumi.Input.mapInputValue<
            TimeOfDayRedisV1beta1,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeEnumInput(
        map['day'],
        WeeklyMaintenanceWindowDayRedisV1beta1.fromValue,
      ),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        TimeOfDayRedisV1beta1.fromMap,
      ),
    );
  }
}
