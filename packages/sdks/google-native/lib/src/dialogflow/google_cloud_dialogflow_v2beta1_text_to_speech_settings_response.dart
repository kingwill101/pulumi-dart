// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Instructs the speech synthesizer on how to generate the output audio content.
class const GoogleCloudDialogflowV2beta1TextToSpeechSettingsResponse({
  /// Optional. Indicates whether text to speech is enabled. Even when this field is false, other settings in this proto are still retained.
  required final pulumi.Input<bool> enableTextToSpeech,

  /// Audio encoding of the synthesized audio content.
  required final pulumi.Input<String> outputAudioEncoding,

  /// Optional. The synthesis sample rate (in hertz) for this audio. If not provided, then the synthesizer will use the default sample rate based on the audio encoding. If this is different from the voice's natural sample rate, then the synthesizer will honor this request by converting to the desired sample rate (which might result in worse audio quality).
  required final pulumi.Input<int> sampleRateHertz,

  /// Optional. Configuration of how speech should be synthesized, mapping from language (https://cloud.google.com/dialogflow/docs/reference/language) to SynthesizeSpeechConfig.
  required final pulumi.Input<Map<String, String>> synthesizeSpeechConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTextToSpeech': enableTextToSpeech,
      'outputAudioEncoding': outputAudioEncoding,
      'sampleRateHertz': sampleRateHertz,
      'synthesizeSpeechConfigs': synthesizeSpeechConfigs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTextToSpeech: pulumi.decodeInput(
        map['enableTextToSpeech'],
        pulumi.decodeBool,
      ),
      outputAudioEncoding: pulumi.decodeInput(
        map['outputAudioEncoding'],
        pulumi.decodeString,
      ),
      sampleRateHertz: pulumi.decodeInput(
        map['sampleRateHertz'],
        pulumi.decodeInt,
      ),
      synthesizeSpeechConfigs: pulumi.decodeInput(
        map['synthesizeSpeechConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
