import 'package:pulumi/pulumi.dart' as pulumi;

/// File format for exported audio file. Currently only in telephony recordings.
enum GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsAudioFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  audioFormatUnspecified("AUDIO_FORMAT_UNSPECIFIED"),
  mulaw("MULAW"),
  mp3("MP3"),
  ogg("OGG");

  static GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsAudioFormat
  fromValue(String value) => switch (value) {
    "AUDIO_FORMAT_UNSPECIFIED" => .audioFormatUnspecified,
    "MULAW" => .mulaw,
    "MP3" => .mp3,
    "OGG" => .ogg,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1SecuritySettingsAudioExportSettingsAudioFormat value: $value',
    ),
  };
}
