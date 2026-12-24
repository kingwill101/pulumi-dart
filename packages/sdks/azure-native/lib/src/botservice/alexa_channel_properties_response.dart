// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Alexa channel.
class const AlexaChannelPropertiesResponse({
  /// The Alexa skill Id
  required final pulumi.Input<String> alexaSkillId,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,

  /// Full Uri used to configured the skill in Alexa
  required final pulumi.Input<String> serviceEndpointUri,

  /// Url fragment used in part of the Uri configured in Alexa
  required final pulumi.Input<String> urlFragment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alexaSkillId': alexaSkillId,
      'isEnabled': isEnabled,
      'serviceEndpointUri': serviceEndpointUri,
      'urlFragment': urlFragment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alexaSkillId: pulumi.decodeInput(
        map['alexaSkillId'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      serviceEndpointUri: pulumi.decodeInput(
        map['serviceEndpointUri'],
        pulumi.decodeString,
      ),
      urlFragment: pulumi.decodeInput(map['urlFragment'], pulumi.decodeString),
    );
  }
}
