// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Slack channel.
class const SlackChannelPropertiesResponse({
  /// The Slack client id
  final pulumi.Input<String?>? clientId,

  /// The Slack client secret. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? clientSecret,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// Whether this channel is validated for the bot
  required final pulumi.Input<bool> isValidated,

  /// The Slack landing page Url
  final pulumi.Input<String?>? landingPageUrl,

  /// The Sms auth token
  required final pulumi.Input<String> lastSubmissionId,

  /// The Slack redirect action
  required final pulumi.Input<String> redirectAction,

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
      'isValidated': isValidated,
      'landingPageUrl': ?landingPageUrl,
      'lastSubmissionId': lastSubmissionId,
      'redirectAction': redirectAction,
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
      isValidated: pulumi.decodeInput(map['isValidated'], pulumi.decodeBool),
      landingPageUrl: pulumi.decodeOptionalInput(
        map['landingPageUrl'],
        pulumi.decodeString,
      ),
      lastSubmissionId: pulumi.decodeInput(
        map['lastSubmissionId'],
        pulumi.decodeString,
      ),
      redirectAction: pulumi.decodeInput(
        map['redirectAction'],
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
