// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Time window specified for hourly operations.
class const ResourcePolicyHourlyCycleResponseComputeBeta({
  /// [Output only] Duration of the time window, automatically chosen to be smallest possible in the given scenario.
  required final pulumi.Input<String> duration,

  /// Defines a schedule with units measured in hours. The value determines how many hours pass between the start of each cycle.
  required final pulumi.Input<int> hoursInCycle,

  /// Time within the window to start the operations. It must be in format "HH:MM", where HH : [00-23] and MM : [00-00] GMT.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'hoursInCycle': hoursInCycle,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      hoursInCycle: pulumi.decodeInput(map['hoursInCycle'], pulumi.decodeInt),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
