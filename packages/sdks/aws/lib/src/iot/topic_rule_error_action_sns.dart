// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionSns({
  /// The message format of the message to publish. Accepted values are "JSON" and "RAW".
  final pulumi.Input<String?>? messageFormat,

  /// The ARN of the IAM role that grants access.
  required final pulumi.Input<String> roleArn,

  /// The ARN of the SNS topic.
  required final pulumi.Input<String> targetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageFormat': ?messageFormat,
      'roleArn': roleArn,
      'targetArn': targetArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageFormat: pulumi.decodeOptionalInput(
        map['messageFormat'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      targetArn: pulumi.decodeInput(map['targetArn'], pulumi.decodeString),
    );
  }
}
