// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionCloudwatchAlarm({
  /// The CloudWatch alarm name.
  required final pulumi.Input<String> alarmName,

  /// The IAM role ARN that allows access to the CloudWatch alarm.
  required final pulumi.Input<String> roleArn,

  /// The reason for the alarm change.
  required final pulumi.Input<String> stateReason,

  /// The value of the alarm state. Acceptable values are: OK, ALARM, INSUFFICIENT_DATA.
  required final pulumi.Input<String> stateValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmName': alarmName,
      'roleArn': roleArn,
      'stateReason': stateReason,
      'stateValue': stateValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmName: pulumi.decodeInput(map['alarmName'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      stateReason: pulumi.decodeInput(map['stateReason'], pulumi.decodeString),
      stateValue: pulumi.decodeInput(map['stateValue'], pulumi.decodeString),
    );
  }
}
