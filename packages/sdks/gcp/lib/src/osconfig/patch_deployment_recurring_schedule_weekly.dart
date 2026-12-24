// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchDeploymentRecurringScheduleWeekly({
  /// IANA Time Zone Database time zone, e.g. "America/New_York".
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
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
