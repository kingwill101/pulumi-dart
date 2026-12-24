// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZonalAutoshiftConfigurationBlockingAlarm({
  /// ARN of the CloudWatch alarm.
  required final pulumi.Input<String> alarmIdentifier,

  /// Type of control condition. Valid value: `CLOUDWATCH`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alarmIdentifier': alarmIdentifier, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmIdentifier: pulumi.decodeInput(
        map['alarmIdentifier'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
