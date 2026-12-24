import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Audio encoding of the audio content to process.
enum GoogleCloudDialogflowCxV3beta1InputAudioConfigAudioEncoding(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  audioEncodingUnspecified("AUDIO_ENCODING_UNSPECIFIED"),
  audioEncodingLinear16("AUDIO_ENCODING_LINEAR_16"),
  audioEncodingFlac("AUDIO_ENCODING_FLAC"),
  audioEncodingMulaw("AUDIO_ENCODING_MULAW"),
  audioEncodingAmr("AUDIO_ENCODING_AMR"),
  audioEncodingAmrWb("AUDIO_ENCODING_AMR_WB"),
  audioEncodingOggOpus("AUDIO_ENCODING_OGG_OPUS"),
  audioEncodingSpeexWithHeaderByte("AUDIO_ENCODING_SPEEX_WITH_HEADER_BYTE");

  static GoogleCloudDialogflowCxV3beta1InputAudioConfigAudioEncoding fromValue(
    String value,
  ) => switch (value) {
    "AUDIO_ENCODING_UNSPECIFIED" => .audioEncodingUnspecified,
    "AUDIO_ENCODING_LINEAR_16" => .audioEncodingLinear16,
    "AUDIO_ENCODING_FLAC" => .audioEncodingFlac,
    "AUDIO_ENCODING_MULAW" => .audioEncodingMulaw,
    "AUDIO_ENCODING_AMR" => .audioEncodingAmr,
    "AUDIO_ENCODING_AMR_WB" => .audioEncodingAmrWb,
    "AUDIO_ENCODING_OGG_OPUS" => .audioEncodingOggOpus,
    "AUDIO_ENCODING_SPEEX_WITH_HEADER_BYTE" =>
      .audioEncodingSpeexWithHeaderByte,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1InputAudioConfigAudioEncoding value: $value',
    ),
  };
}
