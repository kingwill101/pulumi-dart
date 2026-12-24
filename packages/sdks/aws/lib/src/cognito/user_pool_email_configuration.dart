// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolEmailConfiguration({
  /// Email configuration set name from SES.
  final pulumi.Input<String?>? configurationSet,

  /// Email delivery method to use. `COGNITO_DEFAULT` for the default email functionality built into Cognito or `DEVELOPER` to use your Amazon SES configuration. Required to be `DEVELOPER` if `fromEmailAddress` is set.
  final pulumi.Input<String?>? emailSendingAccount,

  /// Sender’s email address or sender’s display name with their email address (e.g., `john@example.com`, `John Smith &lt;john@example.com&gt;` or `\"John Smith Ph.D.\" &lt;john@example.com&gt;`). Escaped double quotes are required around display names that contain certain characters as specified in [RFC 5322](https://tools.ietf.org/html/rfc5322).
  final pulumi.Input<String?>? fromEmailAddress,

  /// REPLY-TO email address.
  final pulumi.Input<String?>? replyToEmailAddress,

  /// ARN of the SES verified email identity to use. Required if `emailSendingAccount` is set to `DEVELOPER`.
  final pulumi.Input<String?>? sourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSet': ?configurationSet,
      'emailSendingAccount': ?emailSendingAccount,
      'fromEmailAddress': ?fromEmailAddress,
      'replyToEmailAddress': ?replyToEmailAddress,
      'sourceArn': ?sourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSet: pulumi.decodeOptionalInput(
        map['configurationSet'],
        pulumi.decodeString,
      ),
      emailSendingAccount: pulumi.decodeOptionalInput(
        map['emailSendingAccount'],
        pulumi.decodeString,
      ),
      fromEmailAddress: pulumi.decodeOptionalInput(
        map['fromEmailAddress'],
        pulumi.decodeString,
      ),
      replyToEmailAddress: pulumi.decodeOptionalInput(
        map['replyToEmailAddress'],
        pulumi.decodeString,
      ),
      sourceArn: pulumi.decodeOptionalInput(
        map['sourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
