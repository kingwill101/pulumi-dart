// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_channel_slack_channel_slack_args_doc}
/// The set of arguments for ChannelSlack.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_slack_channel_slack_args_doc}
class const ChannelSlackArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// The Client ID that will be used to authenticate with Slack.
  required final pulumi.Input<String> clientId,

  /// The Client Secret that will be used to authenticate with Slack.
  required final pulumi.Input<String> clientSecret,

  /// The Slack Landing Page URL.
  final pulumi.Input<String?>? landingPageUrl,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group in which to create the Bot Channel. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Signing Secret that will be used to sign the requests.
  final pulumi.Input<String?>? signingSecret,

  /// The Verification Token that will be used to authenticate with Slack.
  required final pulumi.Input<String> verificationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'landingPageUrl': ?landingPageUrl,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'signingSecret': ?signingSecret,
      'verificationToken': verificationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      landingPageUrl: pulumi.decodeOptionalInput(
        map['landingPageUrl'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signingSecret: pulumi.decodeOptionalInput(
        map['signingSecret'],
        pulumi.decodeString,
      ),
      verificationToken: pulumi.decodeInput(
        map['verificationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
