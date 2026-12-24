// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionBounce({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// Diagnostic message included in the bounce.
  required final pulumi.Input<String> diagnosticMessage,

  /// Human-readable bounce message.
  final pulumi.Input<String?>? message,

  /// ARN of the IAM role used to send the bounce.
  required final pulumi.Input<String> roleArn,

  /// Sender address of the bounce.
  required final pulumi.Input<String> sender,

  /// SMTP reply code.
  required final pulumi.Input<String> smtpReplyCode,

  /// Enhanced status code.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'diagnosticMessage': diagnosticMessage,
      'message': ?message,
      'roleArn': roleArn,
      'sender': sender,
      'smtpReplyCode': smtpReplyCode,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      diagnosticMessage: pulumi.decodeInput(
        map['diagnosticMessage'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      sender: pulumi.decodeInput(map['sender'], pulumi.decodeString),
      smtpReplyCode: pulumi.decodeInput(
        map['smtpReplyCode'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}
