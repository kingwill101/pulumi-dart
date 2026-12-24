// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcePolicySnapshotSchedulePolicyScheduleHourlySchedule({
  /// The number of hours between snapshots.
  required final pulumi.Input<int> hoursInCycle,

  /// Time within the window to start the operations.
  /// It must be in an hourly format "HH:MM",
  /// where HH : [00-23] and MM : [00] GMT. eg: 21:00
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hoursInCycle': hoursInCycle,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hoursInCycle: pulumi.decodeInput(map['hoursInCycle'], pulumi.decodeInt),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
