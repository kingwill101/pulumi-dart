// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleLastScheduledRunResponse({
  /// (Output)
  /// The response of the scheduled run.
  final pulumi.Input<String?>? runResponse,

  /// (Output)
  /// The scheduled run time based on the user-specified schedule.
  final pulumi.Input<String?>? scheduledRunTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runResponse': ?runResponse,
      'scheduledRunTime': ?scheduledRunTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runResponse: pulumi.decodeOptionalInput(
        map['runResponse'],
        pulumi.decodeString,
      ),
      scheduledRunTime: pulumi.decodeOptionalInput(
        map['scheduledRunTime'],
        pulumi.decodeString,
      ),
    );
  }
}
