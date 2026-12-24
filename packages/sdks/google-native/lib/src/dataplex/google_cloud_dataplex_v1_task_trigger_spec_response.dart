// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Task scheduling and trigger settings.
class const GoogleCloudDataplexV1TaskTriggerSpecResponse({
  /// Optional. Prevent the task from executing. This does not cancel already running tasks. It is intended to temporarily disable RECURRING tasks.
  required final pulumi.Input<bool> disabled,

  /// Optional. Number of retry attempts before aborting. Set to zero to never attempt to retry a failed task.
  required final pulumi.Input<int> maxRetries,

  /// Optional. Cron schedule (https://en.wikipedia.org/wiki/Cron) for running tasks periodically. To explicitly set a timezone to the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or "TZ=${IANA_TIME_ZONE}". The ${IANA_TIME_ZONE} may only be a valid string from IANA time zone database. For example, CRON_TZ=America/New_York 1 * * * *, or TZ=America/New_York 1 * * * *. This field is required for RECURRING tasks.
  required final pulumi.Input<String> schedule,

  /// Optional. The first run of the task will be after this time. If not specified, the task will run shortly after being submitted if ON_DEMAND and based on the schedule if RECURRING.
  required final pulumi.Input<String> startTime,

  /// Immutable. Trigger type of the user-specified Task.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': disabled,
      'maxRetries': maxRetries,
      'schedule': schedule,
      'startTime': startTime,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
