// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedInstanceStartStopScheduleSchedule({
  /// Start day of the schedule. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`.
  required final pulumi.Input<String> startDay,

  /// Start time of the schedule in 24-hour format (e.g., `08:00`).
  required final pulumi.Input<String> startTime,

  /// Stop day of the schedule. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`.
  required final pulumi.Input<String> stopDay,

  /// Stop time of the schedule in 24-hour format (e.g., `17:00`).
  required final pulumi.Input<String> stopTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startDay': startDay,
      'startTime': startTime,
      'stopDay': stopDay,
      'stopTime': stopTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startDay: pulumi.decodeInput(map['startDay'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      stopDay: pulumi.decodeInput(map['stopDay'], pulumi.decodeString),
      stopTime: pulumi.decodeInput(map['stopTime'], pulumi.decodeString),
    );
  }
}
