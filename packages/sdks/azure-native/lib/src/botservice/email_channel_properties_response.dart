// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Email channel.
class const EmailChannelPropertiesResponse({
  /// Email channel auth method. 0 Password (Default); 1 Graph.
  final pulumi.Input<double?>? authMethod,

  /// The email address
  required final pulumi.Input<String> emailAddress,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// The magic code for setting up the modern authentication.
  final pulumi.Input<String?>? magicCode,

  /// The password for the email address. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethod': ?authMethod,
      'emailAddress': emailAddress,
      'isEnabled': isEnabled,
      'magicCode': ?magicCode,
      'password': ?password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethod: pulumi.decodeOptionalInput(
        map['authMethod'],
        pulumi.decodeNumber,
      ),
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      magicCode: pulumi.decodeOptionalInput(
        map['magicCode'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
    );
  }
}
