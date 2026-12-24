// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly planned maintenance
class const WeeklyMaintenanceScheduleConfiguration({
  /// The day to run the maintenance job
  required final pulumi.Input<dynamic> day,

  /// The frequency to run the maintenance job
  /// Expected value is 'Weekly'.
  required final pulumi.Input<String> frequency,

  /// The hour to run the maintenance job
  required final pulumi.Input<int> hour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'frequency': frequency, 'hour': hour};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], (value) => value),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
    );
  }
}
