// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Kik channel.
class const KikChannelPropertiesResponse({
  /// Kik API key. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? apiKey,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// Whether this channel is validated for the bot
  final pulumi.Input<bool?>? isValidated,

  /// The Kik user name
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'isEnabled': isEnabled,
      'isValidated': ?isValidated,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      isValidated: pulumi.decodeOptionalInput(
        map['isValidated'],
        pulumi.decodeBool,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
