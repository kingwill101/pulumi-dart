// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A text or ssml response that is preferentially used for TTS output audio synthesis, as described in the comment on the ResponseMessage message.
class const GoogleCloudDialogflowCxV3beta1ResponseMessageOutputAudioTextResponse({
  /// Whether the playback of this message can be interrupted by the end user's speech and the client can then starts the next Dialogflow request.
  required final pulumi.Input<bool> allowPlaybackInterruption,

  /// The SSML text to be synthesized. For more information, see [SSML](/speech/text-to-speech/docs/ssml).
  required final pulumi.Input<String> ssml,

  /// The raw text to be synthesized.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPlaybackInterruption': allowPlaybackInterruption,
      'ssml': ssml,
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPlaybackInterruption: pulumi.decodeInput(
        map['allowPlaybackInterruption'],
        pulumi.decodeBool,
      ),
      ssml: pulumi.decodeInput(map['ssml'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
