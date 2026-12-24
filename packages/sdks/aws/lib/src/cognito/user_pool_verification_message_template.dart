// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolVerificationMessageTemplate({
  /// Default email option. Must be either `CONFIRM_WITH_CODE` or `CONFIRM_WITH_LINK`. Defaults to `CONFIRM_WITH_CODE`.
  final pulumi.Input<String?>? defaultEmailOption,

  /// Email message template. Must contain the `{####}` placeholder. Conflicts with `emailVerificationMessage` argument.
  final pulumi.Input<String?>? emailMessage,

  /// Email message template for sending a confirmation link to the user, it must contain the `{##Click Here##}` placeholder.
  final pulumi.Input<String?>? emailMessageByLink,

  /// Subject line for the email message template. Conflicts with `emailVerificationSubject` argument.
  final pulumi.Input<String?>? emailSubject,

  /// Subject line for the email message template for sending a confirmation link to the user.
  final pulumi.Input<String?>? emailSubjectByLink,

  /// SMS message template. Must contain the `{####}` placeholder. Conflicts with `smsVerificationMessage` argument.
  final pulumi.Input<String?>? smsMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultEmailOption': ?defaultEmailOption,
      'emailMessage': ?emailMessage,
      'emailMessageByLink': ?emailMessageByLink,
      'emailSubject': ?emailSubject,
      'emailSubjectByLink': ?emailSubjectByLink,
      'smsMessage': ?smsMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultEmailOption: pulumi.decodeOptionalInput(
        map['defaultEmailOption'],
        pulumi.decodeString,
      ),
      emailMessage: pulumi.decodeOptionalInput(
        map['emailMessage'],
        pulumi.decodeString,
      ),
      emailMessageByLink: pulumi.decodeOptionalInput(
        map['emailMessageByLink'],
        pulumi.decodeString,
      ),
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      emailSubjectByLink: pulumi.decodeOptionalInput(
        map['emailSubjectByLink'],
        pulumi.decodeString,
      ),
      smsMessage: pulumi.decodeOptionalInput(
        map['smsMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
