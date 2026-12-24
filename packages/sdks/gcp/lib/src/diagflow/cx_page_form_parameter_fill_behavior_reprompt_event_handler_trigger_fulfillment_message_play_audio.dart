// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentMessagePlayAudio({
  /// (Output)
  /// Whether the playback of this message can be interrupted by the end user's speech and the client can then starts the next Dialogflow request.
  ///
  /// &lt;a name="nestedKnowledgeConnectorSettingsTriggerFulfillmentMessagesMixedAudio"&gt;&lt;/a&gt;The `mixedAudio` block contains:
  final pulumi.Input<bool?>? allowPlaybackInterruption,

  /// URI of the audio clip. Dialogflow does not impose any validation on this value. It is specific to the client that reads it.
  required final pulumi.Input<String> audioUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPlaybackInterruption': ?allowPlaybackInterruption,
      'audioUri': audioUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPlaybackInterruption: pulumi.decodeOptionalInput(
        map['allowPlaybackInterruption'],
        pulumi.decodeBool,
      ),
      audioUri: pulumi.decodeInput(map['audioUri'], pulumi.decodeString),
    );
  }
}
