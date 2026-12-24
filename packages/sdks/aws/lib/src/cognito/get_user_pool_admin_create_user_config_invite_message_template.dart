// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolAdminCreateUserConfigInviteMessageTemplate({
  /// - Email message content.
  required final pulumi.Input<String> emailMessage,

  /// - Email message subject.
  required final pulumi.Input<String> emailSubject,

  /// - SMS message content.
  required final pulumi.Input<String> smsMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailMessage': emailMessage,
      'emailSubject': emailSubject,
      'smsMessage': smsMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailMessage: pulumi.decodeInput(
        map['emailMessage'],
        pulumi.decodeString,
      ),
      emailSubject: pulumi.decodeInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      smsMessage: pulumi.decodeInput(map['smsMessage'], pulumi.decodeString),
    );
  }
}
