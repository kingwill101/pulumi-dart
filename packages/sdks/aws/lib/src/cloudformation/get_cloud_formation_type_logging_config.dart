// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudFormationTypeLoggingConfig({
  /// Name of the CloudWatch Log Group where CloudFormation sends error logging information when invoking the type's handlers.
  required final pulumi.Input<String> logGroupName,

  /// ARN of the IAM Role CloudFormation assumes when sending error logging information to CloudWatch Logs.
  required final pulumi.Input<String> logRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupName': logGroupName,
      'logRoleArn': logRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      logRoleArn: pulumi.decodeInput(map['logRoleArn'], pulumi.decodeString),
    );
  }
}
