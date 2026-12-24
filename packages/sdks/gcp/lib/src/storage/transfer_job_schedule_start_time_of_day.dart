// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobScheduleStartTimeOfDay({
  /// Hours of day in 24 hour format. Should be from 0 to 23.
  required final pulumi.Input<int> hours,

  /// Minutes of hour of day. Must be from 0 to 59.
  required final pulumi.Input<int> minutes,

  /// Fractions of seconds in nanoseconds. Must be from 0 to 999,999,999.
  required final pulumi.Input<int> nanos,

  /// Seconds of minutes of the time. Must normally be from 0 to 59.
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
