// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Smsvoicev2EventDestinationCloudwatchLogsDestination({
  /// ARN of the IAM role that End User Messaging SMS assumes to write to the log group.
  required final pulumi.Input<String> iamRoleArn,

  /// ARN of the Amazon CloudWatch log group that receives the events.
  required final pulumi.Input<String> logGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamRoleArn': iamRoleArn,
      'logGroupArn': logGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      logGroupArn: pulumi.decodeInput(map['logGroupArn'], pulumi.decodeString),
    );
  }
}
