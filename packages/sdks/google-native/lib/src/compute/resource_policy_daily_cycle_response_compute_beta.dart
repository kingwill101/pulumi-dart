// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Time window specified for daily operations.
class const ResourcePolicyDailyCycleResponseComputeBeta({
  /// Defines a schedule with units measured in days. The value determines how many days pass between the start of each cycle.
  required final pulumi.Input<int> daysInCycle,

  /// [Output only] A predetermined duration for the window, automatically chosen to be the smallest possible in the given scenario.
  required final pulumi.Input<String> duration,

  /// Start time of the window. This must be in UTC format that resolves to one of 00:00, 04:00, 08:00, 12:00, 16:00, or 20:00. For example, both 13:00-5 and 08:00 are valid.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysInCycle': daysInCycle,
      'duration': duration,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysInCycle: pulumi.decodeInput(map['daysInCycle'], pulumi.decodeInt),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
