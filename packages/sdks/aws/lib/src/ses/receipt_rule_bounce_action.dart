// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleBounceAction({
  /// Message to send.
  required final pulumi.Input<String> message,

  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,

  /// Email address of the sender.
  required final pulumi.Input<String> sender,

  /// RFC 5321 SMTP reply code.
  required final pulumi.Input<String> smtpReplyCode,

  /// RFC 3463 SMTP enhanced status code.
  final pulumi.Input<String?>? statusCode,

  /// ARN of an SNS topic to notify.
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'position': position,
      'sender': sender,
      'smtpReplyCode': smtpReplyCode,
      'statusCode': ?statusCode,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
      sender: pulumi.decodeInput(map['sender'], pulumi.decodeString),
      smtpReplyCode: pulumi.decodeInput(
        map['smtpReplyCode'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
