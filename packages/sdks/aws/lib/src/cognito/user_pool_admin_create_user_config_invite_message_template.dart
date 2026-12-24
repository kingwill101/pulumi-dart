// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolAdminCreateUserConfigInviteMessageTemplate({
  /// Message template for email messages. Must contain `{username}` and `{####}` placeholders, for username and temporary password, respectively.
  final pulumi.Input<String?>? emailMessage,

  /// Subject line for email messages.
  final pulumi.Input<String?>? emailSubject,

  /// Message template for SMS messages. Must contain `{username}` and `{####}` placeholders, for username and temporary password, respectively.
  final pulumi.Input<String?>? smsMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailMessage': ?emailMessage,
      'emailSubject': ?emailSubject,
      'smsMessage': ?smsMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailMessage: pulumi.decodeOptionalInput(
        map['emailMessage'],
        pulumi.decodeString,
      ),
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      smsMessage: pulumi.decodeOptionalInput(
        map['smsMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
