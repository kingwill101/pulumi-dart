// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Microsoft Teams channel.
class MsTeamsChannelPropertiesResponse {
  /// Whether this channel accepted terms
  final pulumi.Input<bool?>? acceptedTerms;

  /// Webhook for Microsoft Teams channel calls
  final pulumi.Input<String?>? callingWebhook;

  /// Deployment environment for Microsoft Teams channel calls
  final pulumi.Input<String?>? deploymentEnvironment;

  /// Enable calling for Microsoft Teams channel
  final pulumi.Input<bool?>? enableCalling;

  /// Webhook for Microsoft Teams channel calls
  final pulumi.Input<String?>? incomingCallRoute;

  /// Whether this channel is enabled for the bot
  final pulumi.Input<bool> isEnabled;

  /// Creates a new [MsTeamsChannelPropertiesResponse].
  /// [acceptedTerms] Whether this channel accepted terms
  /// [callingWebhook] Webhook for Microsoft Teams channel calls
  /// [deploymentEnvironment] Deployment environment for Microsoft Teams channel calls
  /// [enableCalling] Enable calling for Microsoft Teams channel
  /// [incomingCallRoute] Webhook for Microsoft Teams channel calls
  /// [isEnabled] Whether this channel is enabled for the bot
  new({
    this.acceptedTerms,
    this.callingWebhook,
    pulumi.Input<String?>? deploymentEnvironment,
    pulumi.Input<bool?>? enableCalling,
    this.incomingCallRoute,
    required this.isEnabled,
  }) : deploymentEnvironment =
           deploymentEnvironment ??
           pulumi.Input.fromValue('CommercialDeployment'),
       enableCalling = enableCalling ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedTerms': ?acceptedTerms,
      'callingWebhook': ?callingWebhook,
      'deploymentEnvironment': ?deploymentEnvironment,
      'enableCalling': ?enableCalling,
      'incomingCallRoute': ?incomingCallRoute,
      'isEnabled': isEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedTerms: pulumi.decodeOptionalInput(
        map['acceptedTerms'],
        pulumi.decodeBool,
      ),
      callingWebhook: pulumi.decodeOptionalInput(
        map['callingWebhook'],
        pulumi.decodeString,
      ),
      deploymentEnvironment: pulumi.decodeOptionalInput(
        map['deploymentEnvironment'],
        pulumi.decodeString,
      ),
      enableCalling: pulumi.decodeOptionalInput(
        map['enableCalling'],
        pulumi.decodeBool,
      ),
      incomingCallRoute: pulumi.decodeOptionalInput(
        map['incomingCallRoute'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
    );
  }
}
