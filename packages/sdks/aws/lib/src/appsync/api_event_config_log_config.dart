// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiEventConfigLogConfig({
  /// ARN of the IAM role for CloudWatch logs.
  required final pulumi.Input<String> cloudwatchLogsRoleArn,

  /// Log level. Valid values: `NONE`, `ERROR`, `ALL`, `INFO`, `DEBUG`.
  required final pulumi.Input<String> logLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogsRoleArn': cloudwatchLogsRoleArn,
      'logLevel': logLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogsRoleArn: pulumi.decodeInput(
        map['cloudwatchLogsRoleArn'],
        pulumi.decodeString,
      ),
      logLevel: pulumi.decodeInput(map['logLevel'], pulumi.decodeString),
    );
  }
}
