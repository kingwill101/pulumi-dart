// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule({
  /// The number of standby agents to provision at this time. Possible values range between `0` and `maximumConcurrency`.
  required final pulumi.Input<int> count,

  /// The time of day at which the agent count changes, in 24-hour format `HH:MM:SS`.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'time': time};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
