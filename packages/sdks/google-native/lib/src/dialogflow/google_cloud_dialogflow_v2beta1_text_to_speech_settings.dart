// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_text_to_speech_settings_output_audio_encoding.dart';

/// Instructs the speech synthesizer on how to generate the output audio content.
class const GoogleCloudDialogflowV2beta1TextToSpeechSettings({
  /// Optional. Indicates whether text to speech is enabled. Even when this field is false, other settings in this proto are still retained.
  final pulumi.Input<bool?>? enableTextToSpeech,

  /// Audio encoding of the synthesized audio content.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1TextToSpeechSettingsOutputAudioEncoding
  >
  outputAudioEncoding,

  /// Optional. The synthesis sample rate (in hertz) for this audio. If not provided, then the synthesizer will use the default sample rate based on the audio encoding. If this is different from the voice's natural sample rate, then the synthesizer will honor this request by converting to the desired sample rate (which might result in worse audio quality).
  final pulumi.Input<int?>? sampleRateHertz,

  /// Optional. Configuration of how speech should be synthesized, mapping from language (https://cloud.google.com/dialogflow/docs/reference/language) to SynthesizeSpeechConfig.
  final pulumi.Input<Map<String, String>?>? synthesizeSpeechConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTextToSpeech': ?enableTextToSpeech,
      'outputAudioEncoding':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1TextToSpeechSettingsOutputAudioEncoding,
            String
          >(outputAudioEncoding, (value) => value.wireValue),
      'sampleRateHertz': ?sampleRateHertz,
      'synthesizeSpeechConfigs': ?synthesizeSpeechConfigs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTextToSpeech: pulumi.decodeOptionalInput(
        map['enableTextToSpeech'],
        pulumi.decodeBool,
      ),
      outputAudioEncoding: pulumi.decodeEnumInput(
        map['outputAudioEncoding'],
        GoogleCloudDialogflowV2beta1TextToSpeechSettingsOutputAudioEncoding
            .fromValue,
      ),
      sampleRateHertz: pulumi.decodeOptionalInput(
        map['sampleRateHertz'],
        pulumi.decodeInt,
      ),
      synthesizeSpeechConfigs: pulumi.decodeOptionalInput(
        map['synthesizeSpeechConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
