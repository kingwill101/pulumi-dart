// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Synthesizes speech and plays back the synthesized audio to the caller in Telephony Gateway. Telephony Gateway takes the synthesizer settings from `DetectIntentResponse.output_audio_config` which can either be set at request-level or can come from the agent-level synthesizer config.
class const GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeechResponse({
  /// The SSML to be synthesized. For more information, see [SSML](https://developers.google.com/actions/reference/ssml).
  required final pulumi.Input<String> ssml,

  /// The raw text to be synthesized.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ssml': ssml, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ssml: pulumi.decodeInput(map['ssml'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
