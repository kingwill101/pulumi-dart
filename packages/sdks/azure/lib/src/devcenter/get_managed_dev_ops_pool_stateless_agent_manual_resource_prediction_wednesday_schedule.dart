// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule({
  /// The number of standby agents provisioned at this time.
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
