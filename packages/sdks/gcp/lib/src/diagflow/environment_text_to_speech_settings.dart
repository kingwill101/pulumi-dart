// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_text_to_speech_settings_synthesize_speech_config.dart';

class const EnvironmentTextToSpeechSettings({
  /// Indicates whether text to speech is enabled. Even when this field is false, other settings in this proto are still retained.
  final pulumi.Input<bool?>? enableTextToSpeech,

  /// Audio encoding of the synthesized audio content.
  /// Possible values are: `OUTPUT_AUDIO_ENCODING_UNSPECIFIED`, `OUTPUT_AUDIO_ENCODING_LINEAR_16`, `OUTPUT_AUDIO_ENCODING_MP3`, `OUTPUT_AUDIO_ENCODING_MP3_64_KBPS`, `OUTPUT_AUDIO_ENCODING_OGG_OPUS`, `OUTPUT_AUDIO_ENCODING_MULAW`, `OUTPUT_AUDIO_ENCODING_ALAW`.
  final pulumi.Input<String?>? outputAudioEncoding,

  /// The synthesis sample rate (in hertz) for this audio.
  final pulumi.Input<int?>? sampleRateHertz,

  /// Configuration of how speech should be synthesized, mapping from language to SynthesizeSpeechConfig.
  /// Structure is documented below.
  final pulumi.Input<
    List<EnvironmentTextToSpeechSettingsSynthesizeSpeechConfig>?
  >?
  synthesizeSpeechConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTextToSpeech': ?enableTextToSpeech,
      'outputAudioEncoding': ?outputAudioEncoding,
      'sampleRateHertz': ?sampleRateHertz,
      'synthesizeSpeechConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentTextToSpeechSettingsSynthesizeSpeechConfig>,
            List<Map<String, dynamic>>
          >(
            synthesizeSpeechConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentTextToSpeechSettingsSynthesizeSpeechConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTextToSpeech: pulumi.decodeOptionalInput(
        map['enableTextToSpeech'],
        pulumi.decodeBool,
      ),
      outputAudioEncoding: pulumi.decodeOptionalInput(
        map['outputAudioEncoding'],
        pulumi.decodeString,
      ),
      sampleRateHertz: pulumi.decodeOptionalInput(
        map['sampleRateHertz'],
        pulumi.decodeInt,
      ),
      synthesizeSpeechConfigs: pulumi.decodeOptionalInput(
        map['synthesizeSpeechConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentTextToSpeechSettingsSynthesizeSpeechConfig.fromMap,
        ),
      ),
    );
  }
}
