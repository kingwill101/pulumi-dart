// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcePolicySnapshotSchedulePolicyScheduleDailySchedule({
  /// Defines a schedule with units measured in days. The value determines how many days pass between the start of each cycle. Days in cycle for snapshot schedule policy must be 1.
  required final pulumi.Input<int> daysInCycle,

  /// This must be in UTC format that resolves to one of
  /// 00:00, 04:00, 08:00, 12:00, 16:00, or 20:00. For example,
  /// both 13:00-5 and 08:00 are valid.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysInCycle': daysInCycle,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysInCycle: pulumi.decodeInput(map['daysInCycle'], pulumi.decodeInt),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
