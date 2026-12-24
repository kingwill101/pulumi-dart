// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the schedule the pipeline runs on.
class const GoogleCloudDatapipelinesV1ScheduleSpec({
  /// Unix-cron format of the schedule. This information is retrieved from the linked Cloud Scheduler.
  final pulumi.Input<String?>? schedule,

  /// Timezone ID. This matches the timezone IDs used by the Cloud Scheduler API. If empty, UTC time is assumed.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schedule': ?schedule, 'timeZone': ?timeZone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
