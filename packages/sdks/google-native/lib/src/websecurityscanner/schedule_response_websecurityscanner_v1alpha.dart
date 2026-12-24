// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scan schedule configuration.
class const ScheduleResponseWebsecurityscannerV1alpha({
  /// The duration of time between executions in days.
  required final pulumi.Input<int> intervalDurationDays,

  /// A timestamp indicates when the next run will be scheduled. The value is refreshed by the server after each run. If unspecified, it will default to current server time, which means the scan will be scheduled to start immediately.
  required final pulumi.Input<String> scheduleTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalDurationDays': intervalDurationDays,
      'scheduleTime': scheduleTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalDurationDays: pulumi.decodeInput(
        map['intervalDurationDays'],
        pulumi.decodeInt,
      ),
      scheduleTime: pulumi.decodeInput(
        map['scheduleTime'],
        pulumi.decodeString,
      ),
    );
  }
}
