// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a weekly schedule.
class const WeeklyScheduleResponseOsconfigV1beta({
  /// Day of the week.
  required final pulumi.Input<String> dayOfWeek,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfWeek': dayOfWeek};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
    );
  }
}
