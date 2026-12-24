// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A text or ssml response that is preferentially used for TTS output audio synthesis, as described in the comment on the ResponseMessage message.
class const GoogleCloudDialogflowCxV3beta1ResponseMessageOutputAudioText({
  /// The SSML text to be synthesized. For more information, see [SSML](/speech/text-to-speech/docs/ssml).
  final pulumi.Input<String?>? ssml,

  /// The raw text to be synthesized.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ssml': ?ssml, 'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ssml: pulumi.decodeOptionalInput(map['ssml'], pulumi.decodeString),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
