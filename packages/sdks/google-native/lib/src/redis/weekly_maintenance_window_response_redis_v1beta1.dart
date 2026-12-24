// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_of_day_response_redis_v1beta1.dart';

/// Time window in which disruptive maintenance updates occur. Non-disruptive updates can occur inside or outside this window.
class const WeeklyMaintenanceWindowResponseRedisV1beta1({
  /// The day of week that maintenance updates occur.
  required final pulumi.Input<String> day,

  /// Duration of the maintenance window. The current window is fixed at 1 hour.
  required final pulumi.Input<String> duration,

  /// Start time of the window in UTC time.
  required final pulumi.Input<TimeOfDayResponseRedisV1beta1> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'duration': duration,
      'startTime':
          pulumi.Input.mapInputValue<
            TimeOfDayResponseRedisV1beta1,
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
        TimeOfDayResponseRedisV1beta1.fromMap,
      ),
    );
  }
}
