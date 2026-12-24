// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of a scheduled run.
class const GoogleCloudAiplatformV1beta1ScheduleRunResponseResponse({
  /// The response of the scheduled run.
  required final pulumi.Input<String> runResponse,

  /// The scheduled run time based on the user-specified schedule.
  required final pulumi.Input<String> scheduledRunTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runResponse': runResponse,
      'scheduledRunTime': scheduledRunTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runResponse: pulumi.decodeInput(map['runResponse'], pulumi.decodeString),
      scheduledRunTime: pulumi.decodeInput(
        map['scheduledRunTime'],
        pulumi.decodeString,
      ),
    );
  }
}
