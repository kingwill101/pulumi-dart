// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Sms channel.
class const SmsChannelPropertiesResponse({
  /// The Sms account SID. Value only returned through POST to the action Channel List API, otherwise empty.
  required final pulumi.Input<String> accountSID,

  /// The Sms auth token. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? authToken,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// Whether this channel is validated for the bot
  final pulumi.Input<bool?>? isValidated,

  /// The Sms phone
  required final pulumi.Input<String> phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountSID': accountSID,
      'authToken': ?authToken,
      'isEnabled': isEnabled,
      'isValidated': ?isValidated,
      'phone': phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountSID: pulumi.decodeInput(map['accountSID'], pulumi.decodeString),
      authToken: pulumi.decodeOptionalInput(
        map['authToken'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      isValidated: pulumi.decodeOptionalInput(
        map['isValidated'],
        pulumi.decodeBool,
      ),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
    );
  }
}
