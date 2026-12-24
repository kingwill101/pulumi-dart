// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The simple response message containing speech or text.
class const GoogleCloudDialogflowV2beta1IntentMessageSimpleResponseResponse({
  /// Optional. The text to display.
  required final pulumi.Input<String> displayText,

  /// One of text_to_speech or ssml must be provided. Structured spoken response to the user in the SSML format. Mutually exclusive with text_to_speech.
  required final pulumi.Input<String> ssml,

  /// One of text_to_speech or ssml must be provided. The plain text of the speech output. Mutually exclusive with ssml.
  required final pulumi.Input<String> textToSpeech,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayText': displayText,
      'ssml': ssml,
      'textToSpeech': textToSpeech,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayText: pulumi.decodeInput(map['displayText'], pulumi.decodeString),
      ssml: pulumi.decodeInput(map['ssml'], pulumi.decodeString),
      textToSpeech: pulumi.decodeInput(
        map['textToSpeech'],
        pulumi.decodeString,
      ),
    );
  }
}
