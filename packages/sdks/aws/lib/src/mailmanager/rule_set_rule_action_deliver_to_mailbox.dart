// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionDeliverToMailbox({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// ARN of the WorkMail organization.
  required final pulumi.Input<String> mailboxArn,

  /// ARN of the IAM role used to deliver the email.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'mailboxArn': mailboxArn,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      mailboxArn: pulumi.decodeInput(map['mailboxArn'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
