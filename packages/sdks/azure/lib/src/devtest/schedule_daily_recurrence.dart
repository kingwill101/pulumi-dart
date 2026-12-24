// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleDailyRecurrence({
  /// The time each day when the schedule takes effect.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'time': time};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(time: pulumi.decodeInput(map['time'], pulumi.decodeString));
  }
}
