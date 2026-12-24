// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbInstanceMaintenanceSchedule({
  /// Preferred maintenance window in the format `ddd:HH:MM-ddd:HH:MM`. Day must be one of `Mon`, `Tue`, `Wed`, `Thu`, `Fri`, `Sat`, or `Sun`. Provide an empty string to let the system choose a window.
  required final pulumi.Input<String> preferredMaintenanceWindow,

  /// IANA timezone identifier for the maintenance window. For example, `America/New_York` or `UTC`.
  required final pulumi.Input<String> timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredMaintenanceWindow': preferredMaintenanceWindow,
      'timezone': timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredMaintenanceWindow: pulumi.decodeInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
    );
  }
}
