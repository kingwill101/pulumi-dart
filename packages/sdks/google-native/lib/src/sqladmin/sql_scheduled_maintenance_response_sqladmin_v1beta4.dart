// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Any scheduled maintenance for this instance.
class const SqlScheduledMaintenanceResponseSqladminV1beta4({
  required final pulumi.Input<bool> canDefer,

  /// If the scheduled maintenance can be rescheduled.
  required final pulumi.Input<bool> canReschedule,

  /// Maintenance cannot be rescheduled to start beyond this deadline.
  required final pulumi.Input<String> scheduleDeadlineTime,

  /// The start time of any upcoming scheduled maintenance for this instance.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canDefer': canDefer,
      'canReschedule': canReschedule,
      'scheduleDeadlineTime': scheduleDeadlineTime,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canDefer: pulumi.decodeInput(map['canDefer'], pulumi.decodeBool),
      canReschedule: pulumi.decodeInput(
        map['canReschedule'],
        pulumi.decodeBool,
      ),
      scheduleDeadlineTime: pulumi.decodeInput(
        map['scheduleDeadlineTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
