// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters to provide for the DirectLine Speech channel.
class const DirectLineSpeechChannelPropertiesResponse({
  /// The cognitive service region with this channel registration.
  final pulumi.Input<String?>? cognitiveServiceRegion,

  /// The cognitive service id with this channel registration.
  final pulumi.Input<String?>? cognitiveServiceResourceId,

  /// The cognitive service subscription key to use with this channel registration.
  final pulumi.Input<String?>? cognitiveServiceSubscriptionKey,

  /// Custom voice deployment id (optional).
  final pulumi.Input<String?>? customSpeechModelId,

  /// Custom speech model id (optional).
  final pulumi.Input<String?>? customVoiceDeploymentId,

  /// Make this a default bot for chosen cognitive service account.
  final pulumi.Input<bool?>? isDefaultBotForCogSvcAccount,

  /// Whether this channel is enabled or not.
  final pulumi.Input<bool?>? isEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitiveServiceRegion': ?cognitiveServiceRegion,
      'cognitiveServiceResourceId': ?cognitiveServiceResourceId,
      'cognitiveServiceSubscriptionKey': ?cognitiveServiceSubscriptionKey,
      'customSpeechModelId': ?customSpeechModelId,
      'customVoiceDeploymentId': ?customVoiceDeploymentId,
      'isDefaultBotForCogSvcAccount': ?isDefaultBotForCogSvcAccount,
      'isEnabled': ?isEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitiveServiceRegion: pulumi.decodeOptionalInput(
        map['cognitiveServiceRegion'],
        pulumi.decodeString,
      ),
      cognitiveServiceResourceId: pulumi.decodeOptionalInput(
        map['cognitiveServiceResourceId'],
        pulumi.decodeString,
      ),
      cognitiveServiceSubscriptionKey: pulumi.decodeOptionalInput(
        map['cognitiveServiceSubscriptionKey'],
        pulumi.decodeString,
      ),
      customSpeechModelId: pulumi.decodeOptionalInput(
        map['customSpeechModelId'],
        pulumi.decodeString,
      ),
      customVoiceDeploymentId: pulumi.decodeOptionalInput(
        map['customVoiceDeploymentId'],
        pulumi.decodeString,
      ),
      isDefaultBotForCogSvcAccount: pulumi.decodeOptionalInput(
        map['isDefaultBotForCogSvcAccount'],
        pulumi.decodeBool,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
