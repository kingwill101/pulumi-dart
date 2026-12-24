// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule info describing when the server should be started or stopped.
class const ScheduleItemResponse({
  /// Start day.
  required final pulumi.Input<String> startDay,

  /// Start time.
  required final pulumi.Input<String> startTime,

  /// Stop day.
  required final pulumi.Input<String> stopDay,

  /// Stop time.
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
