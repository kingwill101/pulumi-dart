// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Periodic timer event source.
class const PeriodicTimerSourceInfoResponse({
  /// Periodic frequency at which timer event needs to be raised. Supports daily, hourly, minutes, and seconds.
  required final pulumi.Input<String> schedule,

  /// The time of the day that results in a valid trigger. Schedule is computed with reference to the time specified upto seconds. If timezone is not specified the time will considered to be in device timezone. The value will always be returned as UTC time.
  required final pulumi.Input<String> startTime,

  /// Topic where periodic events are published to IoT device.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schedule': schedule,
      'startTime': startTime,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
