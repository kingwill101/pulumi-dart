// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeLogConfigurationCloudwatchLogsLogDestination({
  /// ARN for the CloudWatch log group to which EventBridge sends the log records.
  required final pulumi.Input<String> logGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroupArn': logGroupArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupArn: pulumi.decodeInput(map['logGroupArn'], pulumi.decodeString),
    );
  }
}
