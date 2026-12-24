// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ChannelSlack resources.
class const ChannelSlackState({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? botName,

  /// The Client ID that will be used to authenticate with Slack.
  final pulumi.Input<String?>? clientId,

  /// The Client Secret that will be used to authenticate with Slack.
  final pulumi.Input<String?>? clientSecret,

  /// The Slack Landing Page URL.
  final pulumi.Input<String?>? landingPageUrl,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group in which to create the Bot Channel. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Signing Secret that will be used to sign the requests.
  final pulumi.Input<String?>? signingSecret,

  /// The Verification Token that will be used to authenticate with Slack.
  final pulumi.Input<String?>? verificationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': ?botName,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'landingPageUrl': ?landingPageUrl,
      'location': ?location,
      'resourceGroupName': ?resourceGroupName,
      'signingSecret': ?signingSecret,
      'verificationToken': ?verificationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeOptionalInput(map['botName'], pulumi.decodeString),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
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
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
