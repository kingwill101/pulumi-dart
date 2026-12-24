// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Published upcoming future maintenance schedule.
class const MaintenanceScheduleResponse({
  /// The scheduled end time for the maintenance.
  required final pulumi.Input<String> endTime,

  /// The scheduled start time for the maintenance.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endTime': endTime, 'startTime': startTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
