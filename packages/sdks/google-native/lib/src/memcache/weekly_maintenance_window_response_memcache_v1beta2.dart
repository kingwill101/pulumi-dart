// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_of_day_response_memcache_v1beta2.dart';

/// Time window specified for weekly operations.
class const WeeklyMaintenanceWindowResponseMemcacheV1beta2({
  /// Allows to define schedule that runs specified day of the week.
  required final pulumi.Input<String> day,

  /// Duration of the time window.
  required final pulumi.Input<String> duration,

  /// Start time of the window in UTC.
  required final pulumi.Input<TimeOfDayResponseMemcacheV1beta2> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'duration': duration,
      'startTime':
          pulumi.Input.mapInputValue<
            TimeOfDayResponseMemcacheV1beta2,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        TimeOfDayResponseMemcacheV1beta2.fromMap,
      ),
    );
  }
}
