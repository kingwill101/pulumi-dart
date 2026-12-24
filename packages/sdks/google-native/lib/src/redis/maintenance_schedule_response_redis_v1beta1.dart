// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Upcoming maintenance schedule. If no maintenance is scheduled, fields are not populated.
class const MaintenanceScheduleResponseRedisV1beta1({
  /// If the scheduled maintenance can be rescheduled, default is true.
  required final pulumi.Input<bool> canReschedule,

  /// The end time of any upcoming scheduled maintenance for this instance.
  required final pulumi.Input<String> endTime,

  /// The deadline that the maintenance schedule start time can not go beyond, including reschedule.
  required final pulumi.Input<String> scheduleDeadlineTime,

  /// The start time of any upcoming scheduled maintenance for this instance.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canReschedule': canReschedule,
      'endTime': endTime,
      'scheduleDeadlineTime': scheduleDeadlineTime,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canReschedule: pulumi.decodeInput(
        map['canReschedule'],
        pulumi.decodeBool,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      scheduleDeadlineTime: pulumi.decodeInput(
        map['scheduleDeadlineTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
