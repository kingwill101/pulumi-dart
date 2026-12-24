// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_of_day_memcache_v1beta2.dart';
import 'weekly_maintenance_window_day_memcache_v1beta2.dart';

/// Time window specified for weekly operations.
class const WeeklyMaintenanceWindowMemcacheV1beta2({
  /// Allows to define schedule that runs specified day of the week.
  required final pulumi.Input<WeeklyMaintenanceWindowDayMemcacheV1beta2> day,

  /// Duration of the time window.
  required final pulumi.Input<String> duration,

  /// Start time of the window in UTC.
  required final pulumi.Input<TimeOfDayMemcacheV1beta2> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day':
          pulumi.Input.mapInputValue<
            WeeklyMaintenanceWindowDayMemcacheV1beta2,
            String
          >(day, (value) => value.wireValue),
      'duration': duration,
      'startTime':
          pulumi.Input.mapInputValue<
            TimeOfDayMemcacheV1beta2,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeEnumInput(
        map['day'],
        WeeklyMaintenanceWindowDayMemcacheV1beta2.fromValue,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        TimeOfDayMemcacheV1beta2.fromMap,
      ),
    );
  }
}
