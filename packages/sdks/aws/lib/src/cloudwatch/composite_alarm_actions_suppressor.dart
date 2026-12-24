// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CompositeAlarmActionsSuppressor({
  /// Can be an AlarmName or an ARN from an existing alarm.
  required final pulumi.Input<String> alarm,

  /// The maximum time in seconds that the composite alarm waits after suppressor alarm goes out of the `ALARM` state. After this time, the composite alarm performs its actions.
  required final pulumi.Input<int> extensionPeriod,

  /// The maximum time in seconds that the composite alarm waits for the suppressor alarm to go into the `ALARM` state. After this time, the composite alarm performs its actions.
  required final pulumi.Input<int> waitPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarm': alarm,
      'extensionPeriod': extensionPeriod,
      'waitPeriod': waitPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarm: pulumi.decodeInput(map['alarm'], pulumi.decodeString),
      extensionPeriod: pulumi.decodeInput(
        map['extensionPeriod'],
        pulumi.decodeInt,
      ),
      waitPeriod: pulumi.decodeInput(map['waitPeriod'], pulumi.decodeInt),
    );
  }
}
