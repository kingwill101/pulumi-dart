// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerMaintenanceWindowStartTime({
  /// Day of the week, e.g., `MONDAY`, `TUESDAY`, or `WEDNESDAY`.
  required final pulumi.Input<String> dayOfWeek,

  /// Time, in 24-hour format, e.g., `02:00`.
  required final pulumi.Input<String> timeOfDay,

  /// Time zone in either the Country/City format or the UTC offset format, e.g., `CET`.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'timeOfDay': timeOfDay,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      timeOfDay: pulumi.decodeInput(map['timeOfDay'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
