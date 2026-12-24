// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionCloudwatchLogs({
  /// The payload that contains a JSON array of records will be sent to CloudWatch via a batch call.
  final pulumi.Input<bool?>? batchMode,

  /// The CloudWatch log group name.
  required final pulumi.Input<String> logGroupName,

  /// The IAM role ARN that allows access to the CloudWatch alarm.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchMode': ?batchMode,
      'logGroupName': logGroupName,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchMode: pulumi.decodeOptionalInput(
        map['batchMode'],
        pulumi.decodeBool,
      ),
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
