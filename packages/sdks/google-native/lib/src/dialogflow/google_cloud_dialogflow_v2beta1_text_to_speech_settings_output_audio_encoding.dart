import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Audio encoding of the synthesized audio content.
enum GoogleCloudDialogflowV2beta1TextToSpeechSettingsOutputAudioEncoding(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  outputAudioEncodingUnspecified("OUTPUT_AUDIO_ENCODING_UNSPECIFIED"),
  outputAudioEncodingLinear16("OUTPUT_AUDIO_ENCODING_LINEAR_16"),
  outputAudioEncodingMp3("OUTPUT_AUDIO_ENCODING_MP3"),
  outputAudioEncodingMp364Kbps("OUTPUT_AUDIO_ENCODING_MP3_64_KBPS"),
  outputAudioEncodingOggOpus("OUTPUT_AUDIO_ENCODING_OGG_OPUS"),
  outputAudioEncodingMulaw("OUTPUT_AUDIO_ENCODING_MULAW");

  static GoogleCloudDialogflowV2beta1TextToSpeechSettingsOutputAudioEncoding
  fromValue(String value) => switch (value) {
    "OUTPUT_AUDIO_ENCODING_UNSPECIFIED" => .outputAudioEncodingUnspecified,
    "OUTPUT_AUDIO_ENCODING_LINEAR_16" => .outputAudioEncodingLinear16,
    "OUTPUT_AUDIO_ENCODING_MP3" => .outputAudioEncodingMp3,
    "OUTPUT_AUDIO_ENCODING_MP3_64_KBPS" => .outputAudioEncodingMp364Kbps,
    "OUTPUT_AUDIO_ENCODING_OGG_OPUS" => .outputAudioEncodingOggOpus,
    "OUTPUT_AUDIO_ENCODING_MULAW" => .outputAudioEncodingMulaw,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1TextToSpeechSettingsOutputAudioEncoding value: $value',
    ),
  };
}
