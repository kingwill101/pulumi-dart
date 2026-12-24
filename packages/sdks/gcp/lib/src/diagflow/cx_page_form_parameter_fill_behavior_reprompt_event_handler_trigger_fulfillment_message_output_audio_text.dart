// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentMessageOutputAudioText({
  /// (Output)
  /// Whether the playback of this message can be interrupted by the end user's speech and the client can then starts the next Dialogflow request.
  final pulumi.Input<bool?>? allowPlaybackInterruption,

  /// The SSML text to be synthesized. For more information, see SSML.
  /// This field is part of a union field `source`: Only one of `text` or `ssml` may be set.
  final pulumi.Input<String?>? ssml,

  /// The raw text to be synthesized.
  /// This field is part of a union field `source`: Only one of `text` or `ssml` may be set.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPlaybackInterruption': ?allowPlaybackInterruption,
      'ssml': ?ssml,
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPlaybackInterruption: pulumi.decodeOptionalInput(
        map['allowPlaybackInterruption'],
        pulumi.decodeBool,
      ),
      ssml: pulumi.decodeOptionalInput(map['ssml'], pulumi.decodeString),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
