// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Slack channel.
class const SlackChannelProperties({
  /// The Slack client id
  final pulumi.Input<String?>? clientId,

  /// The Slack client secret. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? clientSecret,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// The Slack landing page Url
  final pulumi.Input<String?>? landingPageUrl,

  /// Whether to register the settings before OAuth validation is performed. Recommended to True.
  final pulumi.Input<bool?>? registerBeforeOAuthFlow,

  /// The Slack permission scopes.
  final pulumi.Input<String?>? scopes,

  /// The Slack signing secret.
  final pulumi.Input<String?>? signingSecret,

  /// The Slack verification token. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? verificationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'isEnabled': isEnabled,
      'landingPageUrl': ?landingPageUrl,
      'registerBeforeOAuthFlow': ?registerBeforeOAuthFlow,
      'scopes': ?scopes,
      'signingSecret': ?signingSecret,
      'verificationToken': ?verificationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      landingPageUrl: pulumi.decodeOptionalInput(
        map['landingPageUrl'],
        pulumi.decodeString,
      ),
      registerBeforeOAuthFlow: pulumi.decodeOptionalInput(
        map['registerBeforeOAuthFlow'],
        pulumi.decodeBool,
      ),
      scopes: pulumi.decodeOptionalInput(map['scopes'], pulumi.decodeString),
      signingSecret: pulumi.decodeOptionalInput(
        map['signingSecret'],
        pulumi.decodeString,
      ),
      verificationToken: pulumi.decodeOptionalInput(
        map['verificationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
