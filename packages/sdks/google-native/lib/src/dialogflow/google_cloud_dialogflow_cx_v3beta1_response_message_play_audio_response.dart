// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an audio clip to be played by the client as part of the response.
class const GoogleCloudDialogflowCxV3beta1ResponseMessagePlayAudioResponse({
  /// Whether the playback of this message can be interrupted by the end user's speech and the client can then starts the next Dialogflow request.
  required final pulumi.Input<bool> allowPlaybackInterruption,

  /// URI of the audio clip. Dialogflow does not impose any validation on this value. It is specific to the client that reads it.
  required final pulumi.Input<String> audioUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPlaybackInterruption': allowPlaybackInterruption,
      'audioUri': audioUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPlaybackInterruption: pulumi.decodeInput(
        map['allowPlaybackInterruption'],
        pulumi.decodeBool,
      ),
      audioUri: pulumi.decodeInput(map['audioUri'], pulumi.decodeString),
    );
  }
}
