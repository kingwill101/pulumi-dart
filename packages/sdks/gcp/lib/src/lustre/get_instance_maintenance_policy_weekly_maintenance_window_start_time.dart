// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMaintenancePolicyWeeklyMaintenanceWindowStartTime({
  /// Hours of a day in 24 hour format. Must be greater than or equal to 0 and
  /// typically must be less than or equal to 23. An API may choose to allow the
  /// value "24:00:00" for scenarios like business closing time.
  required final pulumi.Input<int> hours,

  /// Minutes of an hour. Must be greater than or equal to 0 and less than or
  /// equal to 59.
  required final pulumi.Input<int> minutes,

  /// Fractions of seconds, in nanoseconds. Must be greater than or equal to 0
  /// and less than or equal to 999,999,999.
  required final pulumi.Input<int> nanos,

  /// Seconds of a minute. Must be greater than or equal to 0 and typically must
  /// be less than or equal to 59. An API may allow the value 60 if it allows
  /// leap-seconds.
  required final pulumi.Input<int> seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': hours,
      'minutes': minutes,
      'nanos': nanos,
      'seconds': seconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeInput(map['minutes'], pulumi.decodeInt),
      nanos: pulumi.decodeInput(map['nanos'], pulumi.decodeInt),
      seconds: pulumi.decodeInput(map['seconds'], pulumi.decodeInt),
    );
  }
}
