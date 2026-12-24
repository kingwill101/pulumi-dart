// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionSqs({
  /// The URL of the Amazon SQS queue.
  required final pulumi.Input<String> queueUrl,

  /// The ARN of the IAM role that grants access.
  required final pulumi.Input<String> roleArn,

  /// Specifies whether to use Base64 encoding.
  required final pulumi.Input<bool> useBase64,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queueUrl': queueUrl,
      'roleArn': roleArn,
      'useBase64': useBase64,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queueUrl: pulumi.decodeInput(map['queueUrl'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      useBase64: pulumi.decodeInput(map['useBase64'], pulumi.decodeBool),
    );
  }
}
