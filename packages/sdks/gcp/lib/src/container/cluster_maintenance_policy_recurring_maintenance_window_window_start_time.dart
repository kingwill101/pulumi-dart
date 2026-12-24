// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMaintenancePolicyRecurringMaintenanceWindowWindowStartTime({
  /// The hour of the day (integer value between 0 and 23).
  required final pulumi.Input<int> hours,

  /// The minute of the hour (integer value between 0 and 59).
  required final pulumi.Input<int> minutes,

  /// The second of the minute (integer value between 0 and 59).
  required final pulumi.Input<int> seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': hours,
      'minutes': minutes,
      'seconds': seconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeInput(map['minutes'], pulumi.decodeInt),
      seconds: pulumi.decodeInput(map['seconds'], pulumi.decodeInt),
    );
  }
}
