// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The text response message.
class const GoogleCloudDialogflowCxV3beta1ResponseMessageTextResponse({
  /// Whether the playback of this message can be interrupted by the end user's speech and the client can then starts the next Dialogflow request.
  required final pulumi.Input<bool> allowPlaybackInterruption,

  /// A collection of text responses.
  required final pulumi.Input<List<String>> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPlaybackInterruption': allowPlaybackInterruption,
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPlaybackInterruption: pulumi.decodeInput(
        map['allowPlaybackInterruption'],
        pulumi.decodeBool,
      ),
      text: pulumi.decodeInput(
        map['text'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
