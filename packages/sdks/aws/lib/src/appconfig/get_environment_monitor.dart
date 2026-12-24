// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEnvironmentMonitor({
  /// ARN of the Amazon CloudWatch alarm.
  required final pulumi.Input<String> alarmArn,

  /// ARN of an IAM role for AWS AppConfig to monitor.
  required final pulumi.Input<String> alarmRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmArn': alarmArn,
      'alarmRoleArn': alarmRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmArn: pulumi.decodeInput(map['alarmArn'], pulumi.decodeString),
      alarmRoleArn: pulumi.decodeInput(
        map['alarmRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
