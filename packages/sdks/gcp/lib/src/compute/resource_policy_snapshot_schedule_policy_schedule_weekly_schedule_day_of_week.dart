// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourcePolicySnapshotSchedulePolicyScheduleWeeklyScheduleDayOfWeek({
  /// The day of the week to create the snapshot. e.g. MONDAY
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  required final pulumi.Input<String> day,

  /// Time within the window to start the operations.
  /// It must be in format "HH:MM", where HH : [00-23] and MM : [00-00] GMT.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'startTime': startTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
