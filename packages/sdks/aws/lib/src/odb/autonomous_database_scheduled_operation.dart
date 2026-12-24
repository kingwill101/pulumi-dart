// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseScheduledOperation({
  /// Day of the week.
  required final pulumi.Input<String> dayOfWeek,

  /// Scheduled start time in UTC.
  final pulumi.Input<String?>? scheduledStartTime,

  /// Scheduled stop time in UTC.
  final pulumi.Input<String?>? scheduledStopTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'scheduledStartTime': ?scheduledStartTime,
      'scheduledStopTime': ?scheduledStopTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      scheduledStartTime: pulumi.decodeOptionalInput(
        map['scheduledStartTime'],
        pulumi.decodeString,
      ),
      scheduledStopTime: pulumi.decodeOptionalInput(
        map['scheduledStopTime'],
        pulumi.decodeString,
      ),
    );
  }
}
