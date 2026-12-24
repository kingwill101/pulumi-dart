// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolEmailMfaConfiguration({
  /// The template for the email messages that your user pool sends to users with codes for MFA and sign-in with email OTPs. The message must contain the {####} placeholder. In the message, Amazon Cognito replaces this placeholder with the code. If you don't provide this parameter, Amazon Cognito sends messages in the default format.
  final pulumi.Input<String?>? message,

  /// The subject of the email messages that your user pool sends to users with codes for MFA and email OTP sign-in.
  final pulumi.Input<String?>? subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'subject': ?subject};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
    );
  }
}
