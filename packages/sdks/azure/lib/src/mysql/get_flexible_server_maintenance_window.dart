// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFlexibleServerMaintenanceWindow({
  /// The day of week of the maintenance window.
  required final pulumi.Input<int> dayOfWeek,

  /// The start hour of the maintenance window.
  required final pulumi.Input<int> startHour,

  /// The start minute of the maintenance window.
  required final pulumi.Input<int> startMinute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'startHour': startHour,
      'startMinute': startMinute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeInt),
      startHour: pulumi.decodeInput(map['startHour'], pulumi.decodeInt),
      startMinute: pulumi.decodeInput(map['startMinute'], pulumi.decodeInt),
    );
  }
}
