// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolEmailConfiguration({
  /// - Configuration set used for sending emails.
  required final pulumi.Input<String> configurationSet,

  /// - Email sending account.
  required final pulumi.Input<String> emailSendingAccount,

  /// - Email sender address.
  required final pulumi.Input<String> from,

  /// - Reply-to email address.
  required final pulumi.Input<String> replyToEmailAddress,

  /// - Source ARN for emails.
  required final pulumi.Input<String> sourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSet': configurationSet,
      'emailSendingAccount': emailSendingAccount,
      'from': from,
      'replyToEmailAddress': replyToEmailAddress,
      'sourceArn': sourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSet: pulumi.decodeInput(
        map['configurationSet'],
        pulumi.decodeString,
      ),
      emailSendingAccount: pulumi.decodeInput(
        map['emailSendingAccount'],
        pulumi.decodeString,
      ),
      from: pulumi.decodeInput(map['from'], pulumi.decodeString),
      replyToEmailAddress: pulumi.decodeInput(
        map['replyToEmailAddress'],
        pulumi.decodeString,
      ),
      sourceArn: pulumi.decodeInput(map['sourceArn'], pulumi.decodeString),
    );
  }
}
