// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Telegram channel.
class const TelegramChannelPropertiesResponse({
  /// The Telegram access token. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? accessToken,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// Whether this channel is validated for the bot
  final pulumi.Input<bool?>? isValidated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'isEnabled': isEnabled,
      'isValidated': ?isValidated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      isValidated: pulumi.decodeOptionalInput(
        map['isValidated'],
        pulumi.decodeBool,
      ),
    );
  }
}
