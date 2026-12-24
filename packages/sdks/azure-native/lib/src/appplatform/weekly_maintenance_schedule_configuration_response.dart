// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly planned maintenance
class const WeeklyMaintenanceScheduleConfigurationResponse({
  /// The day to run the maintenance job
  required final pulumi.Input<String> day,

  /// The duration time to run the maintenance job, specified in ISO8601 format, e.g. PT8H
  required final pulumi.Input<String> duration,

  /// The frequency to run the maintenance job
  /// Expected value is 'Weekly'.
  required final pulumi.Input<String> frequency,

  /// The hour to run the maintenance job
  required final pulumi.Input<int> hour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'duration': duration,
      'frequency': frequency,
      'hour': hour,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
    );
  }
}
