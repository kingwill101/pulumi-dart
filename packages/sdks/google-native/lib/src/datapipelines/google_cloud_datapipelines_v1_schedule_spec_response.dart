// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the schedule the pipeline runs on.
class const GoogleCloudDatapipelinesV1ScheduleSpecResponse({
  /// When the next Scheduler job is going to run.
  required final pulumi.Input<String> nextJobTime,

  /// Unix-cron format of the schedule. This information is retrieved from the linked Cloud Scheduler.
  required final pulumi.Input<String> schedule,

  /// Timezone ID. This matches the timezone IDs used by the Cloud Scheduler API. If empty, UTC time is assumed.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextJobTime': nextJobTime,
      'schedule': schedule,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextJobTime: pulumi.decodeInput(map['nextJobTime'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
