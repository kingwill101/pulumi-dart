// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the Alexa channel.
class const AlexaChannelProperties({
  /// The Alexa skill Id
  required final pulumi.Input<String> alexaSkillId,

  /// Whether this channel is enabled for the bot
  required final pulumi.Input<bool> isEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alexaSkillId': alexaSkillId,
      'isEnabled': isEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alexaSkillId: pulumi.decodeInput(
        map['alexaSkillId'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
    );
  }
}
