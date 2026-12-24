// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Daily schedule.
class const DailyScheduleResponse({
  /// List of times of day this schedule has to be run.
  final pulumi.Input<List<String>?>? scheduleRunTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheduleRunTimes': ?scheduleRunTimes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleRunTimes: pulumi.decodeOptionalInput(
        map['scheduleRunTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
