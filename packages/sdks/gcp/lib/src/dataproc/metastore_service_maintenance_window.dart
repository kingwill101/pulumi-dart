// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetastoreServiceMaintenanceWindow({
  /// The day of week, when the window starts.
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  required final pulumi.Input<String> dayOfWeek,

  /// The hour of day (0-23) when the window starts.
  required final pulumi.Input<int> hourOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfWeek': dayOfWeek, 'hourOfDay': hourOfDay};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      hourOfDay: pulumi.decodeInput(map['hourOfDay'], pulumi.decodeInt),
    );
  }
}
