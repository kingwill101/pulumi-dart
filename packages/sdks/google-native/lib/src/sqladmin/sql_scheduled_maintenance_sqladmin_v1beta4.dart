// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Any scheduled maintenance for this instance.
class const SqlScheduledMaintenanceSqladminV1beta4({
  final pulumi.Input<bool?>? canDefer,

  /// If the scheduled maintenance can be rescheduled.
  final pulumi.Input<bool?>? canReschedule,

  /// Maintenance cannot be rescheduled to start beyond this deadline.
  final pulumi.Input<String?>? scheduleDeadlineTime,

  /// The start time of any upcoming scheduled maintenance for this instance.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canDefer': ?canDefer,
      'canReschedule': ?canReschedule,
      'scheduleDeadlineTime': ?scheduleDeadlineTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canDefer: pulumi.decodeOptionalInput(map['canDefer'], pulumi.decodeBool),
      canReschedule: pulumi.decodeOptionalInput(
        map['canReschedule'],
        pulumi.decodeBool,
      ),
      scheduleDeadlineTime: pulumi.decodeOptionalInput(
        map['scheduleDeadlineTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
