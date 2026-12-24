// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents one segment of audio.
class const GoogleCloudDialogflowCxV3beta1ResponseMessageMixedAudioSegmentResponse({
  /// Whether the playback of this segment can be interrupted by the end user's speech and the client should then start the next Dialogflow request.
  required final pulumi.Input<bool> allowPlaybackInterruption,

  /// Raw audio synthesized from the Dialogflow agent's response using the output config specified in the request.
  required final pulumi.Input<String> audio,

  /// Client-specific URI that points to an audio clip accessible to the client. Dialogflow does not impose any validation on it.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPlaybackInterruption': allowPlaybackInterruption,
      'audio': audio,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPlaybackInterruption: pulumi.decodeInput(
        map['allowPlaybackInterruption'],
        pulumi.decodeBool,
      ),
      audio: pulumi.decodeInput(map['audio'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
